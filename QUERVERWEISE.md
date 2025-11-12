# Querverweise in deiner Thesis

## Wie Querverweise funktionieren

Pandoc wandelt deine Markdown-Referenzen automatisch in schöne LaTeX-Querverweise um.

## Tabellen referenzieren

### Tabelle erstellen:

```markdown
| Spalte 1 | Spalte 2 |
|----------|----------|
| Wert 1   | Wert 2   |

: Beschreibung der Tabelle {#tbl:meine-tabelle}
```

### Tabelle referenzieren:

```markdown
Wie in Tabelle \ref{tbl:meine-tabelle} gezeigt wird...
```

**Ergebnis im PDF:** "Wie in Tabelle 1 gezeigt wird..."

## Abbildungen referenzieren

### Abbildung erstellen:

```markdown
![Beschreibung](pfad/zum/bild.png){#fig:mein-bild width=80%}
```

### Abbildung referenzieren:

```markdown
Wie Abbildung \ref{fig:mein-bild} zeigt...
```

**Ergebnis im PDF:** "Wie Abbildung 1 zeigt..."

## Kapitel/Abschnitte referenzieren

### Abschnitt mit ID versehen:

```markdown
# Einleitung {#sec:einleitung}
```

### Abschnitt referenzieren:

```markdown
Wie in Abschnitt \ref{sec:einleitung} beschrieben...
```

**Ergebnis im PDF:** "Wie in Abschnitt 1 beschrieben..."

## Naming Convention für IDs

- **Tabellen:** `{#tbl:beschreibung}` (z.B. `{#tbl:messwerte}`)
- **Abbildungen:** `{#fig:beschreibung}` (z.B. `{#fig:diagramm1}`)
- **Kapitel/Abschnitte:** `{#sec:beschreibung}` (z.B. `{#sec:methodik}`)

## Tipps

✅ **DO:**
- Verwende `\ref{id}` für Querverweise
- Nutze sprechende IDs (z.B. `tbl:messergebnisse` statt `tbl:tab1`)
- Füge immer eine Caption/Beschreibung hinzu

❌ **DON'T:**
- Verwende NICHT `[@tbl:id]` oder `[@fig:id]` (das ist für Literaturverweise)
- Vermeide Leerzeichen in IDs
- Verwende keine Umlaute in IDs

## Beispiele aus deiner Thesis

### Beispiel 1: Tabelle mit Referenz

```markdown
| Messung | Wert | Einheit |
|---------|------|---------|
| Test 1  | 42   | ms      |
| Test 2  | 38   | ms      |

: Messergebnisse der Experimente {#tbl:experimente}

Die in Tabelle \ref{tbl:experimente} dargestellten Ergebnisse zeigen...
```

### Beispiel 2: Abbildung mit Referenz

```markdown
![Prozessablauf des Systems](images/prozess.png){#fig:prozess width=70%}

Der in Abbildung \ref{fig:prozess} dargestellte Prozess verdeutlicht...
```

### Beispiel 3: Kapitel-Referenz

```markdown
# Methodik {#sec:methodik}

...

# Ergebnisse {#sec:ergebnisse}

Wie in Abschnitt \ref{sec:methodik} beschrieben, wurde die Methode X verwendet...
```

## Automatische Nummerierung

LaTeX nummeriert automatisch:
- Tabellen fortlaufend (Tabelle 1, 2, 3, ...)
- Abbildungen fortlaufend (Abbildung 1, 2, 3, ...)
- Kapitel und Abschnitte (1, 1.1, 1.2, 2, 2.1, ...)

Die Nummern werden im Abbildungs- und Tabellenverzeichnis übernommen!
