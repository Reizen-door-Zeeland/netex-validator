# NeTEx-validator als container:
#   docker compose up --build          en open daarna http://localhost:8766
# Bij het starten haalt de container de laatste centrale lijsten (BISON, DOVA) en de laatste CHB-export op bij het NDOV-loket.
FROM python:3.12-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# De CEN XSD (NeTEx 2.0.0, GPL-3.0) staat niet in de repository; de image haalt hem bij het bouwen op.
ADD https://github.com/NeTEx-CEN/NeTEx/archive/refs/tags/v2.0.0.zip /tmp/netex-cen.zip
RUN python -c "import zipfile; z = zipfile.ZipFile('/tmp/netex-cen.zip'); z.extractall('reference/xsd-cen', [n for n in z.namelist() if n.startswith('NeTEx-2.0.0/xsd/') or n == 'NeTEx-2.0.0/LICENSE'])" \
    && rm /tmp/netex-cen.zip

COPY . .
# de regels worden bij het starten naast de schema's gecompileerd en de lijsten komen in schematron/centraal
RUN useradd --create-home app && mkdir -p schematron/centraal && chown -R app /app/schematron
USER app

ENV PYTHONUNBUFFERED=1
EXPOSE 8766
VOLUME /app/schematron/centraal
ENTRYPOINT ["sh", "docker-entrypoint.sh"]
