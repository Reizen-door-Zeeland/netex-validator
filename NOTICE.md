# Material of others in this repository

The MIT licence in `LICENSE` covers what Reizen door Zeeland wrote: the validator (`validator/`), the tools
(`schematron/tools/`) and the hand-written rules (`schematron/regels/`). It does not cover the material below.
**Settle these points before the repository is made public.**

| Path | What it is | Source | Terms |
|---|---|---|---|
| `schematron/bison/master/` | The Schematron rules BISON publishes, copied unchanged (commit in `STAND.txt`) | github.com/BISONNL/NeTEx-NL, folder `sch` on master | No licence file in that repository; the BISON documents are CC BY-ND 3.0 NL. Not established which terms apply to the rules. |
| `schematron/bison/voertuigen/` | The same, from the branch `schematron_fixes` (commit in `STAND.txt`) | github.com/BISONNL/NeTEx-NL | As above. |
| `schematron/generated/` | Rules derived by `schematron/tools/xsd2sch.py` from the NeTEx-NL profile XSD | The XSD of BISON (not in this repository) | A derived work of the XSD. If the XSD falls under CC BY-ND, publishing these files needs the consent of BISON. They can be regenerated from the XSD at any time. |
| `schematron/lib/xslt/` | SchXslt, the Schematron-to-XSLT compiler | codeberg.org/SchXslt/schxslt | MIT (as we know it; no licence file was copied along, check before publishing). |

Not in the repository, fetched or installed separately:

| What | Source | Terms |
|---|---|---|
| CEN NeTEx 2.0.0 XSD (`reference/xsd-cen/`) | github.com/NeTEx-CEN/NeTEx | GPL-3.0 (its `LICENSE` file). The Docker image downloads it while it is built: an image you pass on contains it, with its licence file. |
| NeTEx-NL profile XSD (`reference/xsd-nl/`) | BISON / DOVA | see above |
| Central lists of BISON and DOVA (`schematron/centraal/`) | data.ndovloket.nl/netex/enum | open data of the NDOV loket; terms not checked |
| CHB export (`schematron/centraal/`) | data.ndovloket.nl/haltes | open data of the NDOV loket; terms not checked |
| SaxonC-HE (`saxonche`) | Saxonica | MPL-2.0 (not checked in the package) |
| lxml | lxml.de | BSD-3-Clause |
| pyproj | pyproj4.github.io | MIT (not checked in the package) |
| Leaflet (loaded by the page from unpkg.com) | leafletjs.com | BSD-2-Clause (not checked) |
| Map tiles (loaded by the page) | OpenStreetMap | © OpenStreetMap contributors, ODbL |
