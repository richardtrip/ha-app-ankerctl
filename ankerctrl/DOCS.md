# Ankerctl (Go)

Beheer je AnkerMake M5/M5C 3D-printer direct vanuit je lokale netwerk zonder de officiële Anker/eufyMake-software.

## Eerste installatie

1. Start de app en open de webinterface via **Web UI openen** (standaard op poort `4470`).
2. Ga naar het tabblad **Setup** en log in met je AnkerMake/eufyMake e-mailadres en wachtwoord (of importeer een `login.json`).
3. Zorg dat je Home Assistant-server en de printer zich in hetzelfde lokale netwerk (VLAN/subnet) bevinden.

## Koppelen met PrusaSlicer / OrcaSlicer

1. Voeg een fysieke printer toe met type **OctoPrint**.
2. Vul als hostnaam/IP het IP-adres van Home Assistant in met poort `4470` (bijv. `http://homeassistant.local:4470`).
3. Laat de API-sleutel leeg (tenzij je deze in Ankerctl hebt ingesteld) en klik op **Test**.
