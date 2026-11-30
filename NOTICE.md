# Material of others in this repository

The MIT licence in `LICENSE` covers what Reizen door Zeeland wrote: the validator (`validator/`), the tools
(`schematron/tools/`), the hand-written rules (`schematron/regels/`), the settings and the Docker files. It does not cover
the material below. Checked on 2026-11-30.

## In the repository

| Path | What it is | Source | Terms |
| --- | --- | --- | --- |
| `schematron/lib/xslt/` | SchXslt, the Schematron-to-XSLT compiler | codeberg.org/SchXslt/schxslt | MIT, © 2018-2021 David Maus; the licence text is `schematron/lib/LICENSE`. |
| `schematron/bison/master/` | The Schematron rules BISON publishes, copied unchanged (commit in `STAND.txt`) | github.com/BISONNL/NeTEx-NL, folder `sch` on master | © Platform BISON under Samenwerkingsverband DOVA. The rule files and that repository carry no licence statement; everything else BISON publishes states CC BY-ND 3.0 NL. Taken here to fall under the same licence: copied unchanged, with the source named. See below. |
| `schematron/bison/voertuigen/` | The same, from the branch `schematron_fixes` (commit in `STAND.txt`) | github.com/BISONNL/NeTEx-NL | As above. |
| `schematron/generated/` | Rules derived by `schematron/tools/xsd2sch.py` from the NeTEx-NL profile XSD | The XSD of BISON (not in this repository) | The XSD is property of Platform BISON under Samenwerkingsverband DOVA, published under CC BY-ND 3.0 NL. These files check a delivery against that XSD, unchanged in meaning. See below. |

### How we read the licence of BISON

CC BY-ND 3.0 NL does not allow passing on derived works. We read that as protecting the standard itself: nobody may
publish a changed profile or a standard of their own built on it. The files in `schematron/generated/` do not change the
profile; they are the same constraints in a form a Schematron processor can run, made to check deliveries against the
profile as BISON published it. The rules in `schematron/bison/` are BISON's own files, unchanged.

This is the reading of Reizen door Zeeland, not a statement of BISON or DOVA. If the owner sees it differently, the two
folders can be taken out and fetched or generated at installation: the BISON rules from their repository at the commits
in `STAND.txt`, the derived rules with `xsd2sch.py` from the XSD.

## Not in the repository, fetched or installed separately

| What | Source | Terms |
| --- | --- | --- |
| CEN NeTEx 2.0.0 XSD (`reference/xsd-cen/`) | github.com/NeTEx-CEN/NeTEx | GPL-3.0 (its `LICENSE` file). The Docker image downloads it while it is built: an image you pass on contains it, with its licence file. |
| NeTEx-NL profile XSD (`reference/xsd-nl/`) | BISON / DOVA, github.com/BISONNL/NeTEx-NL | CC BY-ND 3.0 NL (stated in the XSD files) |
| Central lists of BISON and DOVA (`schematron/centraal/`) | data.ndovloket.nl/netex/enum | CC0 according to the NDOV loket (`LICENTIE-CC0.TXT` in the root of data.ndovloket.nl); the BISON files themselves state CC BY-ND 3.0 NL |
| CHB export (`schematron/centraal/`) | data.ndovloket.nl/haltes | CC0, as above |
| SaxonC-HE (`saxonche`) | Saxonica | MPL-2.0 according to Saxonica for the Home Edition; not confirmed here: neither the package nor its page on pypi.org states a licence |
| lxml | lxml.de | BSD-3-Clause (package metadata) |
| pyproj | pyproj4.github.io | MIT (package metadata) |
| Leaflet 1.9.4 (loaded by the page from unpkg.com) | leafletjs.com | BSD-2-Clause (its `LICENSE` file) |
| Map tiles (loaded by the page) | OpenStreetMap | © OpenStreetMap contributors, ODbL |
