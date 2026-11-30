"""What is in a NeTEx-NL file, as plain data for the page: the delivery, lines, booking rules, service hours, points,
stops, vehicles and organisations, plus the areas and stops as GeoJSON for a map.

Written for flex deliveries; a regular timetable gets the parts that apply to it (lines, stops, vehicles, organisations).
Nothing here judges the file: a value that is missing is simply left empty.
"""
from __future__ import annotations

import datetime as dt
import re
from collections import Counter, defaultdict

NS = {"n": "http://www.netex.org.uk/netex", "gml": "http://www.opengis.net/gml/3.2"}
N = "{http://www.netex.org.uk/netex}"
DAYS = ["ma", "di", "wo", "do", "vr", "za", "zo"]
COUNTED = [("Line", "lijnen"), ("ServiceJourney", "ritten"), ("TemplateServiceJourney", "ritsjablonen"),
           ("ServiceJourneyPattern", "ritpatronen"), ("ScheduledStopPoint", "haltes en punten"),
           ("PassengerStopAssignment", "koppelingen aan het CHB"), ("FlexibleStopPlace", "flexgebieden en haltegroepen"),
           ("TimingLink", "verbindingen (TimingLink)"), ("AvailabilityCondition", "geldigheden"), ("Timeband", "tijdvakken"),
           ("Route", "routes"), ("DestinationDisplay", "bestemmingen"), ("VehicleType", "voertuigtypen"),
           ("Vehicle", "voertuigen"), ("Operator", "vervoerders"), ("Notice", "mededelingen")]
MAX_STOPS = 20000


def _t(el, path: str) -> str:
    """Text of the first element at a child path, '' when absent."""
    if el is None:
        return ""
    hit = el.find(path.replace("n:", N))
    return (hit.text or "").strip() if hit is not None and hit.text else ""


def _ref(el, name: str) -> str:
    hit = el.find(N + name) if el is not None else None
    return hit.get("ref", "") if hit is not None else ""


def _short(ref: str) -> str:
    return ref.rsplit(":", 1)[-1] if ref else ""


def duration(text: str) -> str:
    """PT120M -> '2 uur', P15D -> '15 dagen', PT35M -> '35 minuten'; anything else as written."""
    m = re.fullmatch(r"P(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?)?", text or "")
    if not m or not any(m.groups()):
        return text or ""
    d, h, mi, s = (int(x or 0) for x in m.groups())
    minutes = h * 60 + mi
    parts = []
    if d:
        parts.append(f"{d} dag" + ("en" if d != 1 else ""))
    if minutes and minutes % 60 == 0:
        parts.append(f"{minutes // 60} uur")
    elif minutes:
        parts.append(f"{minutes} minuten")
    if s:
        parts.append(f"{s} seconden")
    return " ".join(parts)


def _date(text: str):
    try:
        return dt.date.fromisoformat((text or "")[:10])
    except ValueError:
        return None


def _dates(ac) -> list[dt.date]:
    """The days an AvailabilityCondition is valid on (FromDate..ToDate, thinned by ValidDayBits when present)."""
    first, last = _date(_t(ac, "n:FromDate")), _date(_t(ac, "n:ToDate"))
    bits = re.sub(r"\s+", "", _t(ac, "n:ValidDayBits"))
    if not (first and last):
        return []
    span = (last - first).days + 1
    return [first + dt.timedelta(days=i) for i in range(span) if not bits or (i < len(bits) and bits[i] == "1")]


def _clock(seconds: int) -> str:
    """Seconds since midnight of the operating day as HH:MM; after midnight it runs on (24:10, 25:30)."""
    return f"{seconds // 3600:02d}:{seconds % 3600 // 60:02d}"


def _condition(ac) -> dict:
    """One AvailabilityCondition in words: period, the weekdays it runs on, the number of days and the time bands."""
    first, last = _date(_t(ac, "n:FromDate")), _date(_t(ac, "n:ToDate"))
    on = _dates(ac)
    weekdays = Counter(d.weekday() for d in on)
    bands = [[_t(tb, "n:StartTime")[:5], _t(tb, "n:EndTime")[:5]] for tb in ac.iter(N + "Timeband")]
    return {"id": _short(ac.get("id", "")), "from": first.isoformat() if first else "", "to": last.isoformat() if last else "",
            "days": len(on), "weekdays": [DAYS[i] for i in range(7) if weekdays.get(i)],
            "first_day": on[0].isoformat() if on else "", "last_day": on[-1].isoformat() if on else "",
            "bands": bands, "dates": [d.isoformat() for d in on] if len(on) <= 14 else []}


def summarise(tree) -> dict:
    root = tree.getroot()
    by_id = {}
    counts = Counter()
    wanted = {N + tag for tag, _ in COUNTED}
    for el in root.iter():
        if not isinstance(el.tag, str):
            continue
        if el.tag in wanted:
            counts[el.tag[len(N):]] += 1
        i = el.get("id")
        if i:
            by_id[i] = el

    comp = root.find(f".//{N}CompositeFrame")
    delivery = {
        "timestamp": _t(root, "n:PublicationTimestamp"), "participant": _t(root, "n:ParticipantRef"),
        "description": _t(root, "n:Description"), "netex": root.get("version", ""),
        "valid_from": _t(comp, "n:ValidBetween/n:FromDate")[:10], "valid_to": _t(comp, "n:ValidBetween/n:ToDate")[:10],
        "codespace": _short(_ref(comp.find(N + "FrameDefaults"), "DefaultCodespaceRef")) if comp is not None else "",
        "profile": next((e.get("versionRef") or e.get("version") or "" for e in root.iter(N + "TypeOfFrameRef")), ""),
        "frames": [_short(e.get("ref", "")) for e in root.iter(N + "TypeOfFrameRef")],
    }

    def contact(el) -> dict:
        return {k: _t(el, f"n:{tag}") for k, tag in (("email", "Email"), ("phone", "Phone"), ("url", "Url"), ("details", "FurtherDetails"))}

    organisations = []
    for kind, tag in (("Vervoerder", "Operator"), ("Opdrachtgever", "Authority")):
        for o in root.iter(N + tag):
            organisations.append({"kind": kind, "id": _short(o.get("id", "")), "name": _t(o, "n:Name"), "short": _t(o, "n:ShortName"),
                                  **contact(o.find(N + "CustomerServiceContactDetails"))})
    labels = [{"kind": kind, "id": _short(e.get("id", "")), "name": _t(e, "n:Name"), "description": _t(e, "n:Description"), "url": _t(e, "n:Url")}
              for kind, tag in (("Merk", "Branding"), ("Label", "TypeOfProductCategory")) for e in root.iter(N + tag)]

    vehicle_types = []
    for vt in root.iter(N + "VehicleType"):
        cap = vt.find(f".//{N}PassengerCapacity")
        fac = vt.find(f".//{N}ServiceFacilitySet")
        vehicle_types.append({
            "id": _short(vt.get("id", "")), "name": _t(vt, "n:Name"), "fuel": _t(vt, "n:FuelType"), "mode": _t(vt, "n:TransportMode"),
            "seats": _t(cap, "n:SeatingCapacity"), "standing": _t(cap, "n:StandingCapacity"), "total": _t(cap, "n:TotalCapacity"),
            "wheelchairs": _t(cap, "n:WheelchairPlaceCapacity"), "pushchairs": _t(cap, "n:PushchairCapacity"),
            "low_floor": _t(vt, "n:LowFloor"), "lift_or_ramp": _t(vt, "n:HasLiftOrRamp"), "hoist": _t(vt, "n:HasHoist"),
            "boarding_height": _t(vt, "n:BoardingHeight"), "length": _t(vt, "n:Length"),
            "facilities": " ".join(filter(None, (_t(fac, f"n:{t}") for t in ("MobilityFacilityList", "VehicleAccessFacilityList",
                                                                              "PassengerCommsFacilityList", "SanitaryFacilityList")))),
        })

    # points: what a ScheduledStopPoint stands for (a stop on a quay, a group of stops, or a free area)
    quay = {}
    for psa in root.iter(N + "PassengerStopAssignment"):
        quay[_ref(psa, "ScheduledStopPointRef")] = _ref(psa, "QuayRef") or _ref(psa, "StopPlaceRef")
    area_of = {}
    for fsa in root.iter(N + "FlexibleStopAssignment"):
        area_of[_ref(fsa, "ScheduledStopPointRef")] = by_id.get(_ref(fsa, "FlexibleStopPlaceRef"))

    def point(ref: str) -> dict:
        ssp = by_id.get(ref)
        place = area_of.get(ref)
        if place is not None:
            members = place.findall(f".//{N}members/{N}ScheduledStopPointRef")
            polygon = place.find(f".//{{{NS['gml']}}}Polygon") is not None
            kind = "vrij gebied" if polygon else "haltegroep"
            return {"id": _short(ref), "name": _t(ssp, "n:Name") or _t(place, "n:Name"), "kind": kind, "stops": len(members)}
        return {"id": _short(ref), "name": _t(ssp, "n:Name"), "kind": "halte", "stops": 1}

    # journeys per line, through the pattern when the journey itself has no LineRef
    route_line = {r.get("id"): _ref(r, "LineRef") for r in root.iter(N + "Route")}
    pattern_ends, pattern_line = {}, {}
    for p in root.iter(N + "ServiceJourneyPattern"):
        refs = [_ref(s, "ScheduledStopPointRef") for s in p.iter(N + "StopPointInJourneyPattern")]
        pattern_ends[p.get("id")] = (refs[0], refs[-1], len(refs)) if refs else None
        pattern_line[p.get("id")] = route_line.get(_ref(p, "RouteRef"), "")
    new = lambda: {"journeys": 0, "pairs": set(), "conditions": Counter(), "with_time": 0, "patterns": Counter(),
                   "by_date": Counter(), "first": {}, "last": {}}
    per_line = defaultdict(new)
    cond_dates = {ac.get("id"): _dates(ac) for ac in root.iter(N + "AvailabilityCondition")}
    for j in root.iter(N + "ServiceJourney", N + "TemplateServiceJourney"):
        pat = _ref(j, "ServiceJourneyPatternRef")
        line = _ref(j, "LineRef") or pattern_line.get(pat, "")
        info = per_line[line]
        info["journeys"] += 1
        info["patterns"][pat] += 1
        ends = pattern_ends.get(pat)
        if ends:
            info["pairs"].add((ends[0], ends[1]))
        refs = [c.get("ref") for c in j.iter(N + "AvailabilityConditionRef")]
        for c in refs:
            info["conditions"][c] += 1
        dep = _t(j, "n:DepartureTime")
        if dep:                                     # a journey with a departure time: count it per calendar day
            info["with_time"] += 1
            h, m, sec = (int(v) for v in (dep.split(":") + ["0", "0"])[:3])
            at = int(_t(j, "n:DepartureDayOffset") or 0) * 86400 + h * 3600 + m * 60 + sec
            for d in {d for c in refs for d in cond_dates.get(c, ())}:
                info["by_date"][d] += 1
                info["first"][d] = min(info["first"].get(d, at), at)
                info["last"][d] = max(info["last"].get(d, at), at)

    cond = {ac.get("id"): _condition(ac) for ac in root.iter(N + "AvailabilityCondition")}

    def weekdays(info: dict) -> list[dict]:
        """Per weekday: on how many dates the line runs, journeys per day (lowest and highest), first and last departure."""
        out = []
        for wd in range(7):
            days = [d for d in info["by_date"] if d.weekday() == wd]
            if days:
                n = [info["by_date"][d] for d in days]
                out.append({"day": DAYS[wd], "dates": len(days), "min": min(n), "max": max(n),
                            "first": _clock(min(info["first"][d] for d in days)), "last": _clock(max(info["last"][d] for d in days))})
        return out

    def variants(info: dict) -> list[dict]:
        """The route variants of a line (one per ServiceJourneyPattern), busiest first."""
        out = []
        for pat, n in info["patterns"].most_common(40):
            p, ends = by_id.get(pat), pattern_ends.get(pat)
            if p is None or not ends:
                continue
            dest = by_id.get(_ref(p, "DestinationDisplayRef"))
            out.append({"from": _t(by_id.get(ends[0]), "n:Name"), "to": _t(by_id.get(ends[1]), "n:Name"), "stops": ends[2],
                        "direction": _t(p, "n:DirectionType"), "destination": _t(dest, "n:FrontText") or _t(dest, "n:Name"), "journeys": n})
        return out
    names = {i: _t(e, "n:Name") or _t(e, "n:ShortName") for i, e in by_id.items()
             if e.tag in (N + "Operator", N + "Authority", N + "Branding", N + "TypeOfProductCategory")}

    lines = []
    for ln in root.iter(N + "Line"):
        info = per_line.get(ln.get("id")) or new()
        ext = ln.find(N + "Extensions")
        ba = ln.find(f"{N}bookingArrangements/{N}BookingArrangement")
        acc = ln.find(N + "AccessibilityAssessment")
        flex = len(info["pairs"]) <= 2500 and any(area_of.get(a) is not None or area_of.get(b) is not None for a, b in info["pairs"])
        refs = sorted({r for pair in info["pairs"] for r in pair}) if flex else []
        index = {r: i for i, r in enumerate(refs)}
        lines.append({
            "id": _short(ln.get("id", "")),
            "code": next((pc.text or "" for pc in ln.iter(N + "PrivateCode") if pc.get("type") == "LinePlanningNumber"), ""),
            "public_code": _t(ln, "n:PublicCode"), "name": _t(ln, "n:Name"), "description": _t(ln, "n:Description"),
            "mode": _t(ln, "n:TransportMode"), "submode": next((c.text or "" for c in ln.iterfind(f"{N}TransportSubmode/*")), ""),
            "url": _t(ln, "n:Url"), "colour": _t(ln, "n:Presentation/n:Colour"), "text_colour": _t(ln, "n:Presentation/n:TextColour"),
            "operator": names.get(_ref(ln, "OperatorRef"), _short(_ref(ln, "OperatorRef"))),
            "authority": names.get(_ref(ln, "AuthorityRef"), _short(_ref(ln, "AuthorityRef"))),
            "brand": names.get(_ref(ln, "BrandingRef"), _short(_ref(ln, "BrandingRef"))),
            "label": names.get(_ref(ln, "TypeOfProductCategoryRef"), _short(_ref(ln, "TypeOfProductCategoryRef"))),
            "service": _short(_ref(ln, "TypeOfServiceRef")), "monitored": _t(ln, "n:Monitored"),
            "accessible": _t(acc, "n:MobilityImpairedAccess"),
            "wheelchair": _t(acc, "n:limitations/n:AccessibilityLimitation/n:WheelchairAccess"),
            "flex_type": _t(ln, "n:FlexibleLineType"),
            "rules": {
                "min_distance": _t(ext, "n:MinimumTravelDistance"), "max_distance": _t(ext, "n:MaximumTravelDistance"),
                "pt_factor": _t(ext, "n:MinimumPublicTransportTravelTimeDifferenceFactor"),
                "pt_absolute": duration(_t(ext, "n:MinimumPublicTransportTravelTimeDifferenceAbsolute")),
                "pt_window": duration(_t(ext, "n:NoPublicTransportWindow")),
            },
            "booking": None if ba is None else {
                **contact(ba.find(N + "BookingContact")), "methods": _t(ba, "n:BookingMethods"), "access": _t(ba, "n:BookingAccess"),
                "book_when": _t(ba, "n:BookWhen"), "buy_when": _t(ba, "n:BuyWhen"), "latest": _t(ba, "n:LatestBookingTime"),
                "min": duration(_t(ba, "n:MinimumBookingPeriod")), "max": duration(_t(ba, "n:MaximumBookingPeriod")),
                "booking_url": _t(ba, "n:BookingUrl"), "note": _t(ba, "n:BookingNote"),
            },
            "journeys": info["journeys"], "with_time": info["with_time"],
            "weekdays": weekdays(info) if info["with_time"] else [], "variants": variants(info) if info["with_time"] else [],
            "variants_total": len(info["patterns"]),
            "points": [point(r) for r in refs],
            "pairs": sorted([index[a], index[b]] for a, b in info["pairs"]) if flex else [],
            "conditions": [{**cond[c], "journeys": n} for c, n in info["conditions"].most_common() if c in cond],
        })

    # by the number the traveller knows, numbers before letters
    lines.sort(key=lambda l: (0, int(l["public_code"]), "") if l["public_code"].isdigit() else (1, 0, l["public_code"] or l["code"]))

    stops = []
    for ssp in root.iter(N + "ScheduledStopPoint"):
        i = ssp.get("id")
        if i in area_of or len(stops) >= MAX_STOPS:
            continue
        stops.append({"name": _t(ssp, "n:Name"), "town": _t(ssp, "n:TopographicPlaceView/n:Name"),
                      "code": next((pc.text or "" for pc in ssp.iter(N + "PrivateCode")), ""), "quay": quay.get(i, "")})
    n_stops = counts["ScheduledStopPoint"] - len(area_of)

    return {"delivery": delivery, "counts": [[label, counts[tag]] for tag, label in COUNTED if counts[tag]],
            "organisations": organisations, "labels": labels, "vehicle_types": vehicle_types, "lines": lines,
            "stops": stops, "stops_total": n_stops, "flex": bool(area_of)}


def _to_wgs(root):
    """A function (a, b, srsName) -> (lon, lat). The NL profile writes "lat lon" in EPSG:4326 or "x y" in EPSG:28992 (RD);
    which one is the DefaultLocationSystem of the delivery, unless the element names its own srsName."""
    default = next((e.text or "" for e in root.iter(N + "DefaultLocationSystem")), "")
    rd = None

    def conv(a: float, b: float, srs: str = ""):
        nonlocal rd
        system = srs or default
        # the numbers themselves settle it when the file names no system: RD is in metres, far above 180
        if "28992" in system or (not system and (abs(a) > 180 or abs(b) > 180)):
            if rd is None:
                import pyproj
                rd = pyproj.Transformer.from_crs(28992, 4326, always_xy=True)
            lon, lat = rd.transform(a, b)
            return round(lon, 6), round(lat, 6)
        return b, a
    return conv


def geo(tree) -> dict:
    """Areas (polygons), stops (points) and routes (lines) as GeoJSON features in WGS-84, each with the lines that use it."""
    root = tree.getroot()
    wgs = _to_wgs(root)
    srs_of = lambda el: el.get("srsName") or (el.getparent().get("srsName") if el.getparent() is not None else "") or ""
    x = lambda el, p: el.xpath(p, namespaces=NS)
    by_id = {el.get("id"): el for el in root.iter() if isinstance(el.tag, str) and el.get("id")}
    area_point = {_ref(f, "FlexibleStopPlaceRef"): _ref(f, "ScheduledStopPointRef") for f in root.iter(N + "FlexibleStopAssignment")}

    pattern_ends = {}
    for p in root.iter(N + "ServiceJourneyPattern"):
        refs = [_ref(s, "ScheduledStopPointRef") for s in p.iter(N + "StopPointInJourneyPattern")]
        pattern_ends[p.get("id")] = set(refs)
    line_code = {ln.get("id"): next((pc.text or "" for pc in ln.iter(N + "PrivateCode") if pc.get("type") == "LinePlanningNumber"),
                                    _short(ln.get("id", ""))) for ln in root.iter(N + "Line")}
    route_line = {r.get("id"): _ref(r, "LineRef") for r in root.iter(N + "Route")}
    pattern_line = {p.get("id"): route_line.get(_ref(p, "RouteRef"), "") for p in root.iter(N + "ServiceJourneyPattern")}
    lines_of = defaultdict(set)
    seen_patterns = set()
    for j in root.iter(N + "ServiceJourney", N + "TemplateServiceJourney"):
        pat = _ref(j, "ServiceJourneyPatternRef")
        code = line_code.get(_ref(j, "LineRef") or pattern_line.get(pat, ""))
        if code and (code, pat) not in seen_patterns:
            seen_patterns.add((code, pat))
            for ref in pattern_ends.get(pat, ()):
                lines_of[ref].add(code)

    areas, stops, member_lines = [], [], defaultdict(set)
    for place in root.iter(N + "FlexibleStopPlace"):
        point = area_point.get(place.get("id"), "")
        used = sorted(lines_of.get(point, ()))
        for ref in x(place, ".//n:members/n:ScheduledStopPointRef/@ref"):
            member_lines[ref] |= set(used)
        for poly in x(place, ".//gml:Polygon"):
            rings = []
            for ring in x(poly, "gml:exterior/gml:LinearRing | gml:interior/gml:LinearRing"):
                pl = x(ring, "gml:posList")[0]
                nums = [float(v) for v in (pl.text or "").split()]
                srs = pl.get("srsName") or poly.get("srsName") or ""
                rings.append([list(wgs(nums[i], nums[i + 1], srs)) for i in range(0, len(nums) - 1, 2)])
            if rings:
                areas.append({"type": "Feature", "geometry": {"type": "Polygon", "coordinates": rings},
                              "properties": {"name": _t(place, "n:Name") or _t(by_id.get(point), "n:Name"), "id": _short(place.get("id", "")),
                                             "holes": len(rings) - 1, "lines": used}})
    for ssp in root.iter(N + "ScheduledStopPoint"):
        pos = x(ssp, "n:Location/gml:pos")
        if not pos or len(stops) >= MAX_STOPS:
            continue
        try:
            a, b = (float(v) for v in (pos[0].text or "").split()[:2])
        except ValueError:
            continue
        lon, lat = wgs(a, b, srs_of(pos[0]))
        used = sorted(lines_of.get(ssp.get("id"), set()) | member_lines.get(ssp.get("id"), set()))
        stops.append({"type": "Feature", "geometry": {"type": "Point", "coordinates": [lon, lat]},
                      "properties": {"name": _t(ssp, "n:Name"), "code": next((pc.text or "" for pc in ssp.iter(N + "PrivateCode")), ""),
                                     "lines": used}})
    # routes: per line the RouteLinks of all its routes, each link once
    links = {}
    for rl in root.iter(N + "RouteLink"):
        pl = rl.find(f"{{{NS['gml']}}}LineString/{{{NS['gml']}}}posList")
        if pl is None or not pl.text:
            continue
        try:
            nums = [float(v) for v in pl.text.split()]
        except ValueError:
            continue
        srs = pl.get("srsName") or pl.getparent().get("srsName") or ""
        links[rl.get("id")] = [list(wgs(nums[i], nums[i + 1], srs)) for i in range(0, len(nums) - 1, 2)]
    per_line_links = defaultdict(dict)
    for r in root.iter(N + "Route"):
        code = line_code.get(_ref(r, "LineRef"))
        if code:
            for ref in x(r, ".//n:OnwardRouteLinkRef/@ref"):
                if ref in links:
                    per_line_links[code][ref] = links[ref]
    info = {}
    for ln in root.iter(N + "Line"):
        code = line_code[ln.get("id")]
        public = _t(ln, "n:PublicCode")
        info[code] = {"label": " ".join(filter(None, [public or code, _t(ln, "n:Name")])), "colour": _t(ln, "n:Presentation/n:Colour"),
                      "sort": (0, int(public)) if public.isdigit() else (1, public or code)}
    routes = [{"type": "Feature", "geometry": {"type": "MultiLineString", "coordinates": list(parts.values())},
               "properties": {"name": info[code]["label"], "colour": info[code]["colour"], "lines": [code]}}
              for code, parts in per_line_links.items() if parts]
    used = {c for f in areas + stops + routes for c in f["properties"]["lines"]}
    order = sorted(used, key=lambda c: (info[c]["sort"][0], str(info[c]["sort"][1]).zfill(8)) if c in info else (2, c))
    return {"areas": areas, "stops": stops, "routes": routes, "lines": [[c, info.get(c, {}).get("label", c)] for c in order]}


def _seconds(text: str) -> int:
    """An xsd:duration such as PT1M09S or PT20S in seconds; 0 when it cannot be read."""
    m = re.fullmatch(r"P(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?(?:(\d+(?:\.\d+)?)S)?)?", text or "")
    if not m:
        return 0
    d, h, mi, sec = m.groups()
    return int(d or 0) * 86400 + int(h or 0) * 3600 + int(mi or 0) * 60 + int(float(sec or 0))


def timetable(tree) -> dict | None:
    """A compact index for departure boards: per journey its pattern, time demand type, departure and days; per
    (pattern, time demand type) the offset of every stop from the departure at the first stop. None for a file without
    journeys that have a departure time (a flex delivery).

    Passing times follow the NL profile: DepartureTime at the first stop, then per TimingLink the RunTime of the
    TimeDemandType, plus the WaitTime at a point (which separates arrival and departure there)."""
    root = tree.getroot()
    by_id = {el.get("id"): el for el in root.iter() if isinstance(el.tag, str) and el.get("id")}
    name_of = lambda ref: _t(by_id.get(ref), "n:Name")

    def dest_text(ref: str) -> str:
        d = by_id.get(ref)
        return _t(d, "n:FrontText") or _t(d, "n:Name")

    route_line = {r.get("id"): _ref(r, "LineRef") for r in root.iter(N + "Route")}
    lines = {}
    for ln in root.iter(N + "Line"):
        lines[ln.get("id")] = {"code": _t(ln, "n:PublicCode") or next((pc.text or "" for pc in ln.iter(N + "PrivateCode")), ""),
                               "colour": _t(ln, "n:Presentation/n:Colour"), "text": _t(ln, "n:Presentation/n:TextColour")}

    patterns = {}
    for p in root.iter(N + "ServiceJourneyPattern"):
        seq, dest = [], _ref(p, "DestinationDisplayRef")
        points = p.find(N + "pointsInSequence")
        for pt in (points if points is not None else []):
            if not isinstance(pt.tag, str):
                continue
            dest = _ref(pt, "DestinationDisplayRef") or dest
            ref = _ref(pt, "ScheduledStopPointRef") or _ref(pt, "TimingPointRef")
            seq.append({"ref": ref, "stop": pt.tag == N + "StopPointInJourneyPattern", "link": _ref(pt, "OnwardTimingLinkRef"),
                        "board": _t(pt, "n:ForBoarding") != "false", "dest": dest})
        patterns[p.get("id")] = {"seq": seq, "line": route_line.get(_ref(p, "RouteRef"), "")}

    demand = {}
    for tdt in root.iter(N + "TimeDemandType"):
        demand[tdt.get("id")] = (
            {_ref(r, "TimingLinkRef"): _seconds(_t(r, "n:RunTime")) for r in tdt.iter(N + "JourneyRunTime")},
            {(_ref(w, "ScheduledStopPointRef") or _ref(w, "TimingPointRef")): _seconds(_t(w, "n:WaitTime")) for w in tdt.iter(N + "JourneyWaitTime")})

    offsets: dict[tuple, list] = {}

    def offsets_of(pat: str, tdt: str) -> list:
        key = (pat, tdt)
        if key not in offsets:
            runs, waits = demand.get(tdt, ({}, {}))
            out, t = [], 0
            seq = patterns.get(pat, {"seq": []})["seq"]
            for i, pt in enumerate(seq):
                depart = t + (waits.get(pt["ref"], 0) if i else 0)        # the departure time of the journey is the departure here
                if pt["stop"]:
                    out.append((pt["ref"], depart, pt["board"] and i < len(seq) - 1, pt["dest"]))
                t = depart + runs.get(pt["link"], 0)
            offsets[key] = out
        return offsets[key]

    cond_dates = {ac.get("id"): {d.isoformat() for d in _dates(ac)} for ac in root.iter(N + "AvailabilityCondition")}
    journeys = []
    for j in root.iter(N + "ServiceJourney"):
        dep = _t(j, "n:DepartureTime")
        if not dep:
            continue
        h, m, sec = (int(v) for v in (dep.split(":") + ["0", "0"])[:3])
        pat, tdt = _ref(j, "ServiceJourneyPatternRef"), _ref(j, "TimeDemandTypeRef")
        offsets_of(pat, tdt)
        journeys.append({"pat": pat, "tdt": tdt, "at": int(_t(j, "n:DepartureDayOffset") or 0) * 86400 + h * 3600 + m * 60 + sec,
                         "conds": [c.get("ref") for c in j.iter(N + "AvailabilityConditionRef")],
                         "line": _ref(j, "LineRef") or patterns.get(pat, {}).get("line", ""),
                         "number": next((pc.text or "" for pc in j.iter(N + "PrivateCode") if pc.get("type") == "JourneyNumber"), "")})
    if not journeys:
        return None
    by_name = defaultdict(set)
    for ssp in root.iter(N + "ScheduledStopPoint"):
        by_name[_t(ssp, "n:Name")].add(ssp.get("id"))
    codes = {ssp.get("id"): next((pc.text or "" for pc in ssp.iter(N + "PrivateCode")), "") for ssp in root.iter(N + "ScheduledStopPoint")}
    all_dates = sorted({d for ds in cond_dates.values() for d in ds})
    return {"journeys": journeys, "offsets": offsets, "cond_dates": cond_dates, "lines": lines, "by_name": dict(by_name), "codes": codes,
            "dest": {i: dest_text(i) for i, e in by_id.items() if e.tag == N + "DestinationDisplay"},
            "end": {pat: name_of(p["seq"][-1]["ref"]) if p["seq"] else "" for pat, p in patterns.items()},
            "first_date": all_dates[0] if all_dates else "", "last_date": all_dates[-1] if all_dates else ""}


def departures(index: dict, stop_name: str, date: str) -> dict:
    """All departures on one operating day from the stops with this name (every quay), in order of time."""
    refs = index["by_name"].get(stop_name, set())
    rows = []
    for j in index["journeys"]:
        if not any(date in index["cond_dates"].get(c, ()) for c in j["conds"]):
            continue
        for ref, off, boards, dest in index["offsets"].get((j["pat"], j["tdt"]), ()):
            if ref in refs and boards:
                line = index["lines"].get(j["line"], {})
                rows.append({"at": j["at"] + off, "time": _clock(j["at"] + off), "line": line.get("code", ""), "colour": line.get("colour", ""),
                             "text": line.get("text", ""), "to": index["dest"].get(dest) or index["end"].get(j["pat"], ""),
                             "end": index["end"].get(j["pat"], ""), "quay": index["codes"].get(ref, ""), "journey": j["number"]})
    rows.sort(key=lambda r: (r["at"], r["line"]))
    return {"stop": stop_name, "date": date, "quays": len(refs), "rows": rows}

