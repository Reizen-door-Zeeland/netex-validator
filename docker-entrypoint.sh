#!/bin/sh
# Start van de container: eerst de laatste centrale lijsten en CHB-export ophalen, dan de webpagina.
# LIJSTEN_OPHALEN=nee slaat het ophalen over en gebruikt wat er in schematron/centraal staat.
set -e
if [ "${LIJSTEN_OPHALEN:-ja}" = "nee" ]; then
    python schematron/tools/fetch_central.py --no-download
else
    python schematron/tools/fetch_central.py
fi
# 0.0.0.0 binnen de container; publiceer de poort alleen op 127.0.0.1 van de eigen computer (zie compose.yaml)
exec python validator/server.py --host 0.0.0.0 "$@"
