# Agenten-Bibliothek

Standardprompts für Programmieraufträge in beliebigen Projekten. Der PO steuert alles, der Entwicklungsleiter (EW) setzt um, und beide starten Subagenten nur mit ihrem Standardprompt aus diesem Ordner.

## Aufbau

| Datei | Rolle | Gestartet von | Empfohlenes Modell |
| --- | --- | --- | --- |
| `po.md` | Product Owner, Hauptagent | Meik | Fable 5.2, sonst Opus 5.5 |
| `entwicklungsleiter.md` | Entscheider, delegiert alles | PO | Opus 5.5 |
| `entwickler.md` | Umsetzer | EW | Sonnet 5.5 |
| `reviewer.md` | unabhängige Prüfung | EW | Opus 5.5 |
| `explorer.md` | lesende Suche | EW oder PO | Haiku 5.5 |
| `recherche.md` | Web und Quellen | PO oder EW | Sonnet 5.5 |

Kette: Meik, PO, EW, Entwickler und Reviewer. Das sind zwei Ebenen unter dem Hauptagenten.

## So wird ein Subagent gestartet

1. Der Starter liest die Datei der Rolle komplett.
2. Er ersetzt die Platzhalter-Zeile in Großbuchstaben am Ende durch den strukturierten Auftrag.
3. Er übergibt das Ganze als Prompt an den Subagenten. Den Standardtext ändert er nie, er erweitert nur über den Auftrag.

Das funktioniert mit jedem Agent-Werkzeug. Die Pfade der Bibliothek trägt Meik einmal in `po.md` an der Stelle `[ANGABE FEHLT: Pfad der Agenten-Bibliothek]` ein.

## Optional: als benannte Claude Code Subagenten

Legt man die Dateien als `.claude/agents/<name>.md` (pro Projekt) oder `~/.claude/agents/<name>.md` (für alle Projekte) ab, setzt man vor den Prompt einen Kopf. Beispiel für den Reviewer:

```
---
name: reviewer
description: Unabhängige Code-Prüfung gegen die Akzeptanzkriterien. Nur auf Anforderung des Entwicklungsleiters.
tools: Read, Grep, Glob, Bash
model: opus
---
```

Vorschläge für `tools`: Entwickler `Read, Write, Edit, Bash, Grep, Glob`, Explorer `Read, Grep, Glob, Bash`, Recherche `WebSearch, WebFetch, Read, Grep, Glob`, Entwicklungsleiter `Agent, Bash, Read`. Der Prompttext darunter bleibt unverändert.

## Labels

`labels.sh` legt das Label-Schema in einem Repo an: `PO` und `EW` für die Zuständigkeit, `Entscheidung nötig`, `freigabe: Meik` (setzt nur Meik), Typ, Bereich, Priorität, Status und Sonstige. Die Bereichslabels pro Projekt anpassen.

Regel: Ohne `Entscheidung nötig` arbeitet und mergt der EW selbstständig. Mit dem Label wartet er auf `freigabe: Meik`.
