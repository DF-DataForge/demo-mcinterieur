# MC Interieur – instructies voor Claude

Twee Odoo 20.0-modules: `mc_interieur` (maatwerkflow: intake, TopSolid-offerte, klantportaal, Ardis, werkvloer, plaatsing)
en `website_mc_interieur` (publieke website). Lees eerst `README.md`.

## Belangrijk

- **Odoo 20, niet 19**: `ir.access` (`security/ir.access.csv`), Owl 3, `oi`-iconen in plaats van Font Awesome,
  getypeerde `get_bool`/`set_bool` enzovoort. Volg de stijl van de bestaande code.
- **De gebruikersinterface is in het Nederlands (Vlaams)**, zoals de mockup in `mockup/intake-odoo.html`.
- Werk op een aparte branch en maak een pull request. Push niet rechtstreeks naar `main`.
- Geen echte klantgegevens of geheimen in de repo. Demo-data gebruikt fictieve namen en `example.com`-adressen.

## Werkwijze

- Verhoog `version` in `__manifest__.py` bij een wijziging die een upgrade vraagt. Moeten bestaande gegevens omgezet
  worden, voeg dan een migratiescript toe onder `migrations/<versie>/` (zie `migrations/20.0.1.1.0`).
- De intakevragen met een technische naam die logica sturen (`situation`, `worktop`, `appliance_supply`, `handles`,
  `handle_model`, `drawers`, `lighting`, `dismantle`, `disposal`, `access_info`, `parking`, `utilities`) mogen niet verdwijnen.
- De demo-data (`demo/`) moet blijven werken: met `--with-demo`, achteraf geladen, en na een upgrade.
  De GitHub Actions-workflow `.github/workflows/odoo-install.yml` test die gevallen en de upgrade vanaf `20.0.1.0.0`.
  Pas de verwachte waarden daar aan als je de demo-data bewust wijzigt.
- De websitepagina's worden gegenereerd: pas de inhoud aan in `scripts/gen_website_pages.py` en draai
  `python scripts/gen_website_pages.py`. Bewerk `website_mc_interieur/views/website_pages.xml` niet met de hand.
- TopSolid, Ardis en de CNC zijn gesimuleerd (zie README, *What is simulated*). Voorbeeldbestanden staan in
  `mc_interieur/static/demo_files/`.

## Testen

In een cloudsessie staat Odoo 20.0 in `/opt/odoo` (via het setup-script `scripts/cloud-setup.sh`). Per sessie:

```bash
service postgresql start
su postgres -c "createuser -s root" 2>/dev/null || true
python3 /opt/odoo/odoo-bin --addons-path=/opt/odoo/addons,/opt/odoo/odoo/addons,. \
  -d mc_test -i mc_interieur --with-demo --test-tags=/mc_interieur --stop-after-init
```

Voor de website: `-d mc_web -i website_mc_interieur --test-tags=/website_mc_interieur`.
Gebruik telkens een nieuwe databasenaam, of verwijder de oude eerst (`dropdb mc_test`).
Een pull request draait daarnaast de volledige workflow op GitHub.
