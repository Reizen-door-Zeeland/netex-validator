# netex-validator

Checks a NeTEx file of the Dutch profile (NeTEx-NL 9.3.0, 9.4.0 and the 9.4.1 draft) and shows what is in it. A web page
on your own computer: the file never leaves it.

## What it does

**Validation**, in this order:

1. XML: the file must be well-formed.
2. CEN XSD: structure according to the CEN NeTEx 2.0.0 schema.
3. Rules of the NL profile version of the file (`schematron/nl-<version>.sch`): rules derived from the NL XSD
   (`schematron/generated/`) plus hand-written rules (`schematron/regels/`: business rules for a delivery, the numbered FLEX rules, 9.4.1, own rules).
4. The rules BISON publishes itself (`schematron/bison/`), as warnings, for regular timetables and vehicle files of 9.4.x.

Every message has its place in the file, a way to solve it and can be downloaded as CSV.

**Contents** (tab "Inhoud van het bestand"): the delivery, the lines, a map, the stops, vehicle types and organisations.

- Flex delivery: per line the booking rules, the public-transport test, service hours, the points and a grid of the
  allowed connections; the areas and stops on the map.
- Regular timetable: per line the journeys per weekday and the route variants; the routes on the map; a departure
  board per stop and day. Positions in RD (EPSG:28992) are converted.

## Use

With Docker (nothing else to install):

```bash
docker compose up --build        # then open http://localhost:8766
```

The image holds the CEN schema. At every start the container downloads the latest central lists of BISON and DOVA and the
latest CHB export from data.ndovloket.nl; without internet it goes on with the lists of the last start (kept in a volume).
`LIJSTEN_OPHALEN=nee` skips the download. The page only answers on `localhost`: `compose.yaml` publishes the port on
127.0.0.1. Your own settings: mount a `validator.toml` (see `compose.yaml`).

Without Docker:

```bash
python3 -m venv .venv && .venv/bin/pip install -r requirements.txt
.venv/bin/python validator/server.py --port 8766        # then open http://127.0.0.1:8766
.venv/bin/python schematron/tools/validate.py <file.xml>...   # the NL rules only, on the command line
```

Needed next to the code, not in the repository (see `NOTICE.md` for the terms):

- `reference/xsd-cen/NeTEx-2.0.0/xsd/`: the CEN schema, from the release 2.0.0 of github.com/NeTEx-CEN/NeTEx. Without it
  step 2 is skipped.
- `schematron/centraal/centraal.xml`: the central lists of BISON and DOVA and the stops of the CHB, made by
  `.venv/bin/python schematron/tools/fetch_central.py` (downloads from data.ndovloket.nl). Run it again for newer lists.
- `reference/xsd-nl/`: the NL profile XSD, only for regenerating rules (`xsd2sch.py`) and for the mutation test.

## Settings

`validator.toml` holds what you may want to change without touching the rules:

- per rule the severity (`fout`, `waarschuwing`, `informatie` or `uit`), the message and the fix text. A rule is named by
  its id (`NL.haltekoppeling.aanwezig`), by the kind of a rule derived from the XSD (`opl.waarde`) or by a pattern (`FLEX.*`). The file
  itself explains this with examples;
- the port, the limits and the place of the CEN XSD.

The rules keep their defaults in the Schematron files; the settings file only holds what differs. `docs/regels.md` lists
every rule with its id, severity, message and fix text.

```bash
.venv/bin/python schematron/tools/settings.py                 # checks validator.toml and shows what it changes
.venv/bin/python schematron/tools/settings.py --csv           # every rule, as CSV
.venv/bin/python schematron/tools/settings.py --markdown > docs/regels.md     # after a change of rules or settings
.venv/bin/python validator/server.py --config mine.toml       # lays your own file over validator.toml
```

Restart the web page after a change. A rule id in the settings that fits no rule is reported at the start.

## Maintaining the rules

- `schematron/tools/cen_verouderd.py <CEN xsd dir> 9.4.1-draft` reads what the CEN XSD marks as deprecated in its documentation and writes the information rules `CEN.verouderd.*` (`regels/9.4.1-draft/cen-verouderd.sch`); run `xsd2sch.py` after it.
- `schematron/tools/xsd2sch.py` regenerates `schematron/generated/` and the entry files `nl-<version>.sch` from the NL XSD.
- Hand-written rules: one pattern per file in `schematron/regels/<version or gemeenschappelijk>/`; the fix text of a rule
  is a diagnostic with the same id in `_oplossingen*.sch` and its severity is the `role` (`ERROR`, `WARNING`, `INFO`).
  These are the defaults that `validator.toml` can change. Write `(netex:X)[1]` where a single value is needed and guard
  casts with `castable as`: a rule that fails on a repeated element aborts the whole run.
- `schematron/tools/parity.py mutate <valid file>...` breaks a valid file in thousands of ways and reports what the NL XSD
  rejects but the rules miss. It takes long (hours on several files); `NL_XSD` and `NL_SCH` choose another profile version.

## Limits

- The result is an aid, not an approval: the receiver decides whether a delivery is accepted.
- The CEN check uses NeTEx 2.0.0, while files of the NL profile declare `ntx:1.1`.
- The departure board computes times from the file (departure of the journey plus run times and wait times); checked
  against the totals in one EBS timetable, not against a published timetable.
- The map needs internet for the OpenStreetMap tiles and Leaflet.

## Licence

MIT for our own work, see `LICENSE`. Material of others and what is still to be settled: `NOTICE.md`.
