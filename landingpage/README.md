# Landingpage „Alarmanlage ab 99 €“ (PMax, B2B)

Ersetzt: https://www.protectionone.de/alarmanlage-in-ihrer-region/

## Inhalt
- `index.html`: eigenständige Seite (HTML/CSS/JS).
- `assets/img/`: nur echte Fotos (Fotoshooting Protection One sowie Bestandsbilder von protectionone.de), Logo als SVG aus der Original-.ai-Datei, Siegel und Kundenlogos. Keine KI-Bilder.
- `assets/fonts/`: Titillium Web (Hausschrift laut CD-Manual) als selbst gehostete WOFF2-Dateien. Die Seite lädt keine Ressourcen von Drittanbietern (DSGVO).
- `.htaccess`: Apache-Konfiguration für Hetzner Webhosting (HTTPS-Weiterleitung, Caching, Komprimierung, Sicherheits-Header).

## CI (CD-Manual)
Primärblau #11568C (Headlines, Flächen), Rot #DD012D (Preis, CTA), Grau #767A7D. Hell-freundliche Bildwelt mit Blau-Schwerpunkt, keine gestellt wirkenden Motive.

## Ansprache und Preis
- Rein B2B, Privathaushalte werden nur mitgenommen.
- Preis überall: „ab 99 € zzgl. MwSt.“, Fläche: „bis 199 m²“.
- Keine Vertragsdetails, Verweis auf das individuelle Angebot.

## Aufbau
1. Hero: Headline, Preisschild, 4 USPs, Angebots-Check (Gewerbe bis 199 m² / über 199 m² / Privat) und Foto Installation.
2. Kennzahlen, 3. Zielgruppen-Karten, 4. Leistungen, 5. Ablauf Live-Einbruchschutz, 6. Risiken für Unternehmen, 7. Vergleich, 8. Beratung vor Ort, 9. Siegel/Referenzen/Kundenlogos, 10. FAQ, 11. Abschluss-CTA.
- Sticky CTA-Leiste auf Mobilgeräten.

## Lead-Generator und Tracking
- Alle Angebots-CTAs verlinken auf den bestehenden WordPress-Lead-Generator: https://www.protectionone.de/angebot-einholen/
- Die Lead-Generator-Links öffnen im gleichen Tab (Kundenvorgabe). Alle übrigen externen Links (Referenzen, Impressum, Datenschutz, AGB) öffnen in einem neuen Tab.
- `gclid`, `gbraid`, `wbraid` und `utm_*` werden automatisch an diese Links angehängt.
- dataLayer-Events: `lp_cta_leadgenerator` (cta = Position des Buttons), `lp_cta_click` (Telefon, Referenzen).
- Die Conversion fällt weiterhin auf dem WordPress-Lead-Generator an: Ziel/Conversion-Aktion „Protection One GA4 (web) Leadgenerator Angebot abgesendet“ (GA4-Property G-VBXK3Z5BPK, in Google Ads für PMax genutzt).

## Hosting auf Hetzner

Die Seite ist rein statisch (HTML, Bilder, Schriften), es gibt keinen Build-Schritt. Hochgeladen wird der Inhalt des Ordners `landingpage/`.

### Variante A: Hetzner Webhosting (Apache)
1. Domain bzw. Subdomain in der Hetzner-Konsole (konsoleH) anlegen und SSL (Let's Encrypt) aktivieren.
2. Inhalt von `landingpage/` inklusive `.htaccess` per SFTP oder `deploy/deploy.sh` in den Dokumentenordner der Domain laden.
3. Die `.htaccess` übernimmt HTTPS-Weiterleitung, Caching und Sicherheits-Header.

### Variante B: Hetzner Cloud Server (nginx)
1. `deploy/nginx.conf` nach `/etc/nginx/sites-available/landingpage` kopieren, `LP-DOMAIN.de` ersetzen, Site aktivieren.
2. Zertifikat mit `certbot --nginx -d <domain>` einrichten, `nginx -t && systemctl reload nginx`.
3. Dateien nach `/var/www/landingpage` laden (`deploy/deploy.sh`).

### Hochladen per Skript
```bash
HETZNER_HOST=<host> HETZNER_USER=<user> HETZNER_PATH=<zielordner> HETZNER_PORT=222 ./deploy/deploy.sh
```
Port 222 gilt für Hetzner Webhosting, beim Cloud Server Port 22 (Standard).

### Automatisches Deployment (GitHub Actions)
`.github/workflows/deploy-hetzner.yml` lädt die Seite bei jedem Push auf `main` hoch, sobald im Repository diese Secrets hinterlegt sind: `HETZNER_SSH_KEY`, `HETZNER_HOST`, `HETZNER_USER`, `HETZNER_PATH` (optional die Variable `HETZNER_PORT`). Ohne Secrets wird der Schritt übersprungen.

## Cookie-Banner und Tracking (GA4, Meta)

Der Cookie-Banner ist in `index.html` eingebaut, ohne externen Anbieter.

- **Consent Mode v2:** Standard ist „denied“ für `analytics_storage`, `ad_storage`, `ad_user_data` und `ad_personalization`. Nach der Auswahl folgt `gtag('consent','update', …)`.
- **Kategorien:** Notwendig (immer aktiv), Statistik (GA4), Marketing (Meta-Pixel, Google Ads).
- **Speicherung:** `localStorage` unter `po_consent_v1`, gültig 12 Monate. Danach erscheint der Banner erneut. Über „Cookie-Einstellungen“ im Seitenfuß lässt sich die Auswahl jederzeit ändern.
- **GTM nur nach Einwilligung:** Der Container `GTM-TJ8DR7D3` wird erst geladen, wenn „Statistik“ oder „Marketing“ erlaubt ist (Klick im Banner oder gespeicherte Einwilligung). Ohne Auswahl oder bei „Nur notwendige“ geht keine Anfrage an Google. Das GTM-Snippet steckt dafür in der Funktion `poLoadGTM()` im `<head>`. Es gibt bewusst kein `<noscript>`-iframe, weil es GTM ohne Einwilligung laden würde.
- **Widerruf:** Wird eine erteilte Einwilligung über „Cookie-Einstellungen“ zurückgenommen, löscht die Seite die Cookies `_ga*`, `_gid`, `_gcl_*`, `_fbp` und `_fbc` und lädt neu, damit bereits geladene Skripte entfernt werden.
- **dataLayer-Event `consent_update`** mit `consent_statistics` (true/false), `consent_marketing` (true/false) und `consent_source` (`banner` oder `stored`).

Einrichtung im GTM:
- GA4-Tags nur mit Einwilligung `analytics_storage` auslösen (zusätzliche Einwilligungsprüfung im Tag).
- Meta-Pixel nur auslösen, wenn `consent_marketing` = true ist (Trigger auf `consent_update`).
- CTA-Klicks: Events `lp_cta_leadgenerator` und `lp_cta_click` mit dem Parameter `cta` an GA4 und an Meta (Custom Event) senden, Meta nur bei Marketing-Einwilligung.
