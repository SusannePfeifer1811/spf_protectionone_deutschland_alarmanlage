# GTM-Container mit Claude in Chrome einrichten

Ziel: Die Datei `gtm-import-GTM-TJ8DR7D3.json` in den Container **GTM-TJ8DR7D3** importieren, testen und veröffentlichen. Dazu kommen die GA4-Dimensionen für die CTA-Auswertung.

Dauer: etwa 15 Minuten.

## Vorbereitung
1. Laden Sie die Datei `gtm-import-GTM-TJ8DR7D3.json` herunter, zum Beispiel in den Ordner „Downloads“.
2. Melden Sie sich in Chrome mit dem Google-Konto an, das Zugriff auf den Tag Manager und auf GA4 hat. Im Tag Manager brauchen Sie mindestens die Berechtigung „Veröffentlichen“.
3. Öffnen Sie https://tagmanager.google.com in einem neuen Tab. Starten Sie dann die Claude-Erweiterung über das Symbol in der Chrome-Leiste.
4. Wenn Claude fragt, erlauben Sie den Zugriff auf `tagmanager.google.com`. Für Schritt 3 erlauben Sie zusätzlich `analytics.google.com`.

> **Wichtig:** Claude in Chrome kann den Datei-Dialog Ihres Computers nicht bedienen. Die JSON-Datei wählen Sie deshalb selbst aus, wenn Claude Sie darum bittet. Alles andere erledigt Claude.

## Schritt 1: Container importieren
Kopieren Sie diesen Auftrag in Claude in Chrome:

```
Öffne im Google Tag Manager den Container GTM-TJ8DR7D3 und gehe zu
Verwaltung → Container importieren.
Klicke auf „Containerdatei auswählen“ und warte, bis ich die Datei
gtm-import-GTM-TJ8DR7D3.json selbst ausgewählt habe.
Einstellungen danach:
- Arbeitsbereich: Vorhanden → Default Workspace
- Importoption: Zusammenführen → „In Konflikt stehende Tags, Trigger und
  Variablen umbenennen“
Zeig mir vor dem Bestätigen die Vorschau der Änderungen. Erwartet sind
4 Tags, 4 Trigger und 4 Variablen, die neu hinzugefügt werden. Nichts
soll geändert oder gelöscht werden.
Bestätige erst, wenn ich zugestimmt habe. Veröffentliche nichts.
```

Prüfen Sie die Vorschau und geben Sie Claude dann die Freigabe. Diese Tags müssen angelegt werden:
- GA4 - Google-Tag
- GA4 - Event - cta_click
- Meta - Pixel Basis (nur mit Marketing-Einwilligung)
- Meta - CTA_Click

## Schritt 2: Testen und veröffentlichen
Dieser Schritt geht erst, wenn die Landingpage auf der Subdomain online ist. Ersetzen Sie `LP-URL` durch die echte Adresse.

```
Starte im Tag Manager (Container GTM-TJ8DR7D3) die „Vorschau“ mit der
URL LP-URL und prüfe im Tag Assistant:
1. Beim Laden ohne Einwilligung: „GA4 - Google-Tag“ feuert,
   die beiden Meta-Tags feuern NICHT.
2. Klicke auf der Landingpage im Cookie-Banner auf „Alle akzeptieren“:
   Jetzt feuert „Meta - Pixel Basis“ genau einmal.
3. Klicke auf den Button „Angebot anfordern“ im Kopfbereich:
   „GA4 - Event - cta_click“ und „Meta - CTA_Click“ feuern je einmal.
   Die Seite wechselt dabei im selben Tab zum Lead-Generator.
Fasse mir die Ergebnisse in einer kurzen Liste zusammen.
Wenn alles stimmt, bereite die Veröffentlichung vor:
Versionsname „LP Alarmanlage – GA4 + Meta“. Veröffentliche erst
nach meiner Zustimmung.
```

Wenn ein Punkt nicht stimmt, veröffentlichen Sie nicht. Leiten Sie Claudes Zusammenfassung stattdessen an mich oder an die Entwicklung weiter.

## Schritt 3: GA4-Dimensionen anlegen
Diesen Schritt können Sie gleich nach Schritt 1 erledigen.

```
Öffne Google Analytics und wähle die Property mit der Mess-ID
G-KGSW2YZS35. Gehe zu Verwaltung → Benutzerdefinierte Definitionen
und lege zwei benutzerdefinierte Dimensionen an:
1. Name „CTA-Position“, Bereich „Ereignis“, Ereignisparameter „cta_position“
2. Name „CTA-Typ“, Bereich „Ereignis“, Ereignisparameter „cta_typ“
Markiere „cta_click“ NICHT als Schlüsselereignis.
```

Die Werte erscheinen erst 24 bis 48 Stunden nach den ersten Klicks in den Berichten.

## Tipps
- **Kontrolle vor jeder Freigabe:** Claude fragt vor dem Bestätigen des Imports und vor dem Veröffentlichen nach. Lesen Sie diese Rückfragen kurz durch.
- **Falsche Auswahl:** Falls Claude „Überschreiben“ statt „Zusammenführen“ ausgewählt hat, brechen Sie ab und starten Sie Schritt 1 neu. Solange Sie nicht bestätigen, wird nichts geändert.
- **Google-Anmeldung:** Wenn Google eine erneute Anmeldung oder eine Zwei-Faktor-Bestätigung verlangt, erledigen Sie das selbst. Sagen Sie Claude danach „weiter“.
- **Rückgängig machen:** Unter Verwaltung → Versionen kann jede veröffentlichte Version wiederhergestellt werden.
