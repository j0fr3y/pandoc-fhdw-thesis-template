# FHDW-Logo hinzufügen

## Schritt 1: Logo besorgen

Lade das offizielle FHDW-Logo herunter. Das Logo sollte im PNG- oder JPG-Format vorliegen.

Quellen:
- FHDW-Website
- Deine Hochschul-Unterlagen
- Corporate Design Richtlinien deiner Hochschule

## Schritt 2: Logo ins Projekt kopieren

Speichere das Logo als `fhdw-logo.png` in diesem Ordner (`assets/`).

```bash
# Beispiel: Logo von anderem Ort kopieren
cp /pfad/zum/logo.png assets/fhdw-logo.png
```

## Schritt 3: Logo in metadata.yaml aktivieren

Öffne die Datei `metadata.yaml` im Projekt-Root und entferne die Kommentarzeichen vor der logo-Zeile:

```yaml
# Vorher (Logo deaktiviert):
# logo: "assets/fhdw-logo.png"

# Nachher (Logo aktiviert):
logo: "assets/fhdw-logo.png"
```

## Schritt 4: PDF neu bauen

```bash
make build
```

Das Logo erscheint jetzt oben auf der Titelseite!

## Tipps

- **Format**: PNG mit transparentem Hintergrund funktioniert am besten
- **Auflösung**: Mindestens 300 DPI für Druckqualität
- **Größe**: Das Template skaliert das Logo automatisch auf 40% der Seitenbreite
- **Alternative Formate**: Du kannst auch JPG oder PDF verwenden, passe dann den Dateinamen in `metadata.yaml` an

## Problemlösung

Falls das Logo nicht erscheint:
1. Prüfe den Dateipfad in `metadata.yaml` (relativ zum Projekt-Root)
2. Stelle sicher, dass die Datei `assets/fhdw-logo.png` existiert
3. Prüfe die Build-Ausgabe auf Fehler: `make build`
