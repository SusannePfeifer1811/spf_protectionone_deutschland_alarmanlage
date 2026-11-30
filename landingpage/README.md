# Landingpage „Alarmanlage ab 99 €“ (PMax, B2B)

Ersetzt: https://www.protectionone.de/alarmanlage-in-ihrer-region/

## Inhalt
- `index.html`: eigenständige Seite (HTML/CSS/JS).
- `assets/img/`: nur echte Fotos (Fotoshooting Protection One sowie Bestandsbilder von protectionone.de), Logo als SVG aus der Original-.ai-Datei, Siegel und Kundenlogos. Keine KI-Bilder.
- `assets/fonts/`: Titillium Bold/Black (Hausschrift laut CD-Manual). Regular/Semibold kommen über „Titillium Web“ (Google Fonts); im Live-Betrieb gern durch die lokal gehosteten Titillium-Dateien ersetzen (DSGVO).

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
- `gclid`, `gbraid`, `wbraid` und `utm_*` werden automatisch an diese Links angehängt.
- dataLayer-Events: `lp_cta_leadgenerator` (cta = Position des Buttons), `lp_cta_click` (Telefon, Referenzen).
- Die Conversion (`generate_lead`) fällt weiterhin auf der Danke-Seite des WordPress-Lead-Generators an.
