# Landingpage „Alarmanlage ab 99 €“ (PMax)

Ersetzt: https://www.protectionone.de/alarmanlage-in-ihrer-region/

## Inhalt
- `index.html`: eigenständige Seite (HTML/CSS/JS, keine Abhängigkeiten außer Google Font „Barlow“ als Ersatz für die CI-Schrift urw-din).
- `assets/img/`: ausschließlich vorhandene Original-Fotos, Siegel und Logos von protectionone.de, keine KI-Bilder.

## Aufbau (conversion-optimiert)
1. Hero: Angebot 99 € netto (117,81 € brutto), Zielgruppe, 4 USPs und der **Lead-Generator direkt above the fold**.
2. Kennzahlen (98,3 % SVQ, 24/7 NSL, 25+ Jahre, Securitas).
3. „Für wen gilt das 99-€-Paket?“ (Privat / Gewerbe < 199 m² / größere Objekte).
4. Leistungsumfang, 5. Ablauf Live-Einbruchschutz, 6. Vergleich, 7. PKS-Fakten, 8. Siegel und Referenzen, 9. FAQ, 10. Abschluss-CTA.
- Sticky CTA-Leiste auf Mobilgeräten (Anrufen / Angebot sichern).

## Lead-Generator
Privat: Kundentyp → Objektart → Zeitpunkt → PLZ → Kontakt (5 Schritte)
Gewerbe: zusätzlich Fläche (unter 100 / 100–198 / ab 199 m² / weiß nicht) mit Hinweis auf 99-€-Eignung (6 Schritte).
Auswahlkarten springen automatisch weiter. Mitgeschickt werden `gclid`/`gbraid`/`wbraid` und UTM-Parameter.

### Anbindung
`<form id="leadForm" data-endpoint="">` → URL des CRM-/WordPress-Endpunkts eintragen (POST, JSON). Ohne Endpunkt läuft die Seite im Demo-Modus.

### Tracking (dataLayer für GTM)
- `lp_start`, `lp_step_complete` (lp_step, lp_step_name), `lp_cta_click` (cta)
- `generate_lead` → als Google-Ads-Conversion für PMax verwenden; enthält `user_data` (E-Mail, Telefon) für Enhanced Conversions und `angebot_99` (true/false) für wertbasiertes Bieten.

## Vor dem Livegang zu klären
- Rechtliche Prüfung der Preisangabe: Bei Privatkunden verlangt die PAngV den Bruttopreis. Er steht deshalb überall direkt neben dem Nettopreis.
- Vertragslaufzeit, einmalige Kosten und genauer Paketinhalt für die Fußnote ¹.
- Datenschutztext und Einwilligung im Formular, Consent-Banner (Borlabs) und GTM-Container einbinden.
- Abgrenzung „weniger als 199 m²“ bestätigen.
