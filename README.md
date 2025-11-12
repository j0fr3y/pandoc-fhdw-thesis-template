# Praxisarbeit Template# Pandoc Thesis Devcontainer



Eine strukturierte Vorlage für wissenschaftliche Arbeiten (Bachelor-/Masterarbeit, Projektarbeit) mit Pandoc und Markdown.Kurze Anleitung, um in einem Devcontainer eine Bachelorarbeit mit Pandoc zu bauen.



## 📁 ProjektstrukturVoraussetzungen:

- VS Code mit Remote - Containers / Dev Containers

```

praxisarbeit-template/Wie benutzen:

├── metadata.yaml              # Metadaten (Titel, Autor, Abstract, etc.)

├── references.bib             # BibTeX-Quellenverzeichnis1. Öffne das Projekt in VS Code.

├── apa.csl                    # APA 7 Zitierstil2. Öffne die Command Palette und wähle "Dev Containers: Reopen in Container".

├── front-matter/              # Titelseite, Abstract, etc.3. Im Container kannst du bauen mit:

│   └── abstract.md

├── chapters/                  # Hauptkapitel der Arbeit```bash

│   ├── 01-einleitung.mdmake build

│   ├── 02-grundlagen.md```

│   ├── 03-methodik.md

│   ├── 04-ergebnisse.mdDie erzeugte PDF liegt in `build/thesis.pdf`.

│   ├── 05-diskussion.md

│   └── 06-fazit.mdTipps:

├── appendix/                  # Anhänge- Passe `thesis.md`, `references.bib` und `scripts/build.sh` an.

│   ├── A-technische-details.md- Du kannst weitere CSL-Dateien (Zitationsstile) hinzufügen und in `build.sh` referenzieren.

│   └── B-materialien.md
├── build/                     # Generierte PDFs
│   └── thesis.pdf
└── scripts/
    └── build.sh              # Build-Script
```

## 🚀 Schnellstart

### 1. Metadaten anpassen

Bearbeite `metadata.yaml` und trage deine Daten ein:

```yaml
title: "Titel deiner Arbeit"
author: "Dein Name"
date: "November 2025"
```

### 2. Kapitel schreiben

Bearbeite die Markdown-Dateien in `chapters/`:

- `01-einleitung.md` - Einleitung und Forschungsfrage
- `02-grundlagen.md` - Theoretische Grundlagen
- `03-methodik.md` - Methodik und Vorgehen
- `04-ergebnisse.md` - Ergebnisse
- `05-diskussion.md` - Diskussion der Ergebnisse
- `06-fazit.md` - Zusammenfassung und Ausblick

### 3. PDF erstellen

```bash
make build
```

Das fertige PDF findest du in `build/thesis.pdf`.

## 📚 Zitieren

### Quellen hinzufügen

Füge deine Quellen in `references.bib` ein:

```bibtex
@book{doe2020,
  author = {Doe, John},
  title = {Ein Buch über Forschung},
  year = {2020},
  publisher = {Universitätsverlag}
}
```

### Im Text zitieren

Verwende die Citation-Syntax von Pandoc:

```markdown
Laut Forschung ist dies wichtig [@doe2020].
Mehrere Quellen [@doe2020; @smith2021].
Doe (2020) zeigt, dass... [@doe2020].
```

**Wichtig:** Keine Leerzeichen nach `[` oder vor `]`!

## 🎨 Formatierung

### Überschriften

```markdown
# Kapitel (Level 1)
## Abschnitt (Level 2)
### Unterabschnitt (Level 3)
```

### Querverweise

```markdown
# Einleitung {#sec:einleitung}

Wie in [@sec:einleitung] beschrieben...
```

### Tabellen

```markdown
| Spalte 1 | Spalte 2 |
|----------|----------|
| Wert 1   | Wert 2   |

: Tabellenbeschreibung {#tbl:meine-tabelle}

Siehe [@tbl:meine-tabelle] für Details.
```

### Abbildungen

```markdown
![Bildbeschreibung](pfad/zum/bild.png){#fig:mein-bild width=80%}

Wie [@fig:mein-bild] zeigt...
```

## 📋 Anhänge

Füge zusätzliche Materialien in `appendix/` hinzu:

- `A-technische-details.md` - Technische Details
- `B-materialien.md` - Ergänzende Materialien
- Weitere Anhänge nach Bedarf

## 🔧 Erweiterte Optionen

### Neue Kapitel hinzufügen

1. Erstelle eine neue Datei in `chapters/`, z.B. `07-neues-kapitel.md`
2. Füge sie in `scripts/build.sh` zur `INPUT_FILES` Liste hinzu

### Zitierstil ändern

Lade einen anderen CSL-Stil herunter (z.B. von https://github.com/citation-style-language/styles):

```bash
curl -o ieee.csl https://raw.githubusercontent.com/citation-style-language/styles/master/ieee.csl
```

Ändere in `metadata.yaml`:

```yaml
csl: ieee.csl
```

### PDF-Optionen anpassen

In `metadata.yaml` kannst du verschiedene Optionen setzen:

```yaml
fontsize: 12pt
linestretch: 1.5
geometry: margin=2.5cm
```

## 📦 Anforderungen

- Pandoc (>= 2.11)
- XeLaTeX (Teil von TeXLive)
- Make (optional, für `make build`)

### Installation (Ubuntu/Debian)

```bash
sudo apt update
sudo apt install -y pandoc texlive-xetex texlive-fonts-recommended texlive-latex-extra
```

### Mit Dev Container

Dieses Projekt enthält eine `.devcontainer`-Konfiguration. In VS Code:

1. Installiere die "Dev Containers" Extension
2. Command Palette (F1) → "Dev Containers: Reopen in Container"
3. Alle Tools sind automatisch installiert!

## 🛠️ Befehle

```bash
make build    # PDF erstellen
make clean    # Build-Ordner löschen
```

## 💡 Tipps

- **Strukturiert arbeiten**: Ein Kapitel pro Datei macht die Organisation einfacher
- **Regelmäßig bauen**: Teste dein PDF häufig, um Fehler früh zu erkennen
- **Versionskontrolle**: Nutze Git, um Änderungen zu verfolgen
- **Backup**: Sichere deine Arbeit regelmäßig

## 📖 Weitere Ressourcen

- [Pandoc Manual](https://pandoc.org/MANUAL.html)
- [Markdown Guide](https://www.markdownguide.org/)
- [Citation Style Language](https://citationstyles.org/)
- [APA Style Guide](https://apastyle.apa.org/)

## 📝 Lizenz

Anpassen nach Bedarf.
