# Tracking: GTM-Container GTM-TJ8DR7D3

- GA4-Mess-ID: `G-KGSW2YZS35`
- Meta-Pixel-ID: `210839563616483`
- Import-Datei: `gtm-import-GTM-TJ8DR7D3.json`

## Inhalt

| Tag | Auslöser | Einwilligung |
|---|---|---|
| GA4 - Google-Tag (Seitenaufruf) | Initialization – All Pages | nur Statistik (`analytics_storage` erforderlich) |
| GA4 - Event `cta_click` mit `cta_position` und `cta_typ` | `lp_cta_leadgenerator`, `lp_cta_click` | nur Statistik (`analytics_storage` erforderlich) |
| Meta - Pixel Basis (`PageView`) | `consent_update` mit `consent_marketing` = true | nur Marketing |
| Meta - Custom Event `CTA_Click` | CTA-Events mit `consent_marketing` = true | nur Marketing |

Der Container selbst wird von der Landingpage erst nach einer Einwilligung (Statistik oder Marketing) geladen.

Variablen: `DLV - cta`, `DLV - consent_marketing`, `DLV - consent_statistics`, `JS - cta_typ`.

## Import
1. Tag Manager → Verwaltung → Container importieren → Datei wählen.
2. Arbeitsbereich: „Vorhanden“ (Default Workspace), Option **Zusammenführen** → „Konflikte umbenennen“.
3. Vorschau mit der Landingpage starten und prüfen:
   - Ohne Einwilligung verbindet sich der Tag Assistant nicht, weil GTM nicht geladen wird. Das ist richtig so. Erst im Banner zustimmen.
   - Nur „Statistik“: GA4-Tags feuern, Meta-Tags nicht.
   - „Alle akzeptieren“: Meta-Pixel Basis feuert einmal, GA4 sendet den Seitenaufruf.
   - CTA-Klick: `cta_click` in GA4 (DebugView) und `CTA_Click` in Meta (Events Manager → Test Events), jeweils einmal.
4. Container veröffentlichen.

## In GA4 ergänzen
- Benutzerdefinierte Dimensionen (Ereignisbereich) für `cta_position` und `cta_typ` anlegen, sonst erscheinen die Werte nicht in den Berichten.
- `cta_click` nicht als Schlüsselereignis (Conversion) markieren: Die Conversion ist das Absenden des Lead-Generators auf www.protectionone.de.
