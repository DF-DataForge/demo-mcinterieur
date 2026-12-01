#!/bin/bash
# Setup script for the claude.ai/code cloud environment (paste it under Setup script in the environment).
# Installs Odoo 20.0 in /opt/odoo with its Python requirements, the same way .github/workflows/odoo-install.yml does.
# PostgreSQL 16 is already on the cloud VM; start it per session (see CLAUDE.md, "Testen").

apt-get update
apt-get install -y --no-install-recommends libldap2-dev libsasl2-dev libpq-dev postgresql-client || true

if [ ! -d /opt/odoo ]; then
  git clone --depth 1 --branch 20.0 https://github.com/odoo/odoo /opt/odoo
fi

python3 -m pip install --break-system-packages --upgrade pip wheel || true
python3 -m pip install --break-system-packages -r /opt/odoo/requirements.txt
# barcode images in reports (ReportLab renderer)
python3 -m pip install --break-system-packages rl-renderPM==4.0.3 || true

exit 0
