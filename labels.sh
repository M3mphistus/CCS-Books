#!/usr/bin/env bash
# Legt das Label-Schema des Product Owners in einem Repo an.
# Einmal pro Projekt im Repo-Ordner ausführen, nach `gh auth login`.
# Wiederholbar: --force aktualisiert vorhandene Labels.
# Standard-Labels von GitHub löschen: CLEAN_DEFAULTS=1 ./labels.sh
# Die Bereichslabels unten sind ein Vorschlag und werden pro Projekt angepasst.
set -euo pipefail

mk() { gh label create "$1" --color "$2" --description "$3" --force; }

if [ "${CLEAN_DEFAULTS:-0}" = "1" ]; then
  for l in bug documentation duplicate enhancement "good first issue" "help wanted" invalid question wontfix; do
    gh label delete "$l" --yes 2>/dev/null || true
  done
fi

# Zuständigkeit: genau eins pro offenem Issue (Ball liegt bei)
mk "PO" "5319e7" "Ball liegt beim Product Owner"
mk "EW" "1d76db" "Ball liegt beim Entwicklungsleiter"

# Entscheidung: nur wenn Meik unbedingt entscheiden muss
mk "Entscheidung nötig" "d93f0b" "Wartet auf Meik, Arbeit erst nach seiner Freigabe"

# Freigabe: nur Meik setzt dieses Label, nie ein Agent
mk "freigabe: Meik" "2ea44f" "Meik hat zugestimmt"

# Typ: genau eins
mk "typ: feature"      "a2eeef" "Neue Funktion"
mk "typ: bug"          "d73a4a" "Fehler"
mk "typ: refactor"     "c5def5" "Umbau ohne neue Funktion"
mk "typ: tests"        "bfd4f2" "Tests schreiben oder verbessern"
mk "typ: doku"         "0075ca" "Dokumentation"
mk "typ: setup"        "d4c5f9" "Projekt, Build, CI, Werkzeuge"
mk "typ: entscheidung" "e99695" "Entscheidung von Meik nötig"
mk "typ: frage"        "d876e3" "Frage an Meik"
mk "typ: idee"         "ffd8b1" "Vorschlag an den PO"
mk "typ: epic"         "3e4b9e" "Sammel-Ticket mit Unterticket"

# Bereich: mindestens eins bei Tickets (pro Projekt anpassen)
mk "bereich: logik" "006b75" "Kernlogik"
mk "bereich: daten" "006b75" "Daten und Konfiguration"
mk "bereich: ui"    "0b7285" "Oberfläche"
mk "bereich: infra" "1b1f23" "Build, Deployment, Werkzeuge"

# Priorität: genau eins bei Tickets
mk "prio: hoch"    "b60205" "Zuerst"
mk "prio: mittel"  "e99d42" "Danach"
mk "prio: niedrig" "fef2c0" "Wenn Zeit ist"

# Status: höchstens eins (erledigt = Issue geschlossen)
mk "status: in Arbeit"          "ededed" "Der Entwicklungsleiter arbeitet gerade daran"
mk "status: im Review"          "c2e0c6" "PR offen, wird geprüft"
mk "status: blockiert"          "000000" "Wartet auf ein anderes Issue"
mk "status: wartet auf Antwort" "fbca04" "Wartet auf Antwort von Meik"

# Sonstige
mk "eskaliert"              "b60205" "Dritte Rückgabe, der PO schneidet neu oder fragt Meik"
mk "braucht Test von Meik"  "f9d0c4" "Muss von Meik von Hand geprüft werden"
mk "Lizenz prüfen"          "bfdadc" "Lizenz einer Abhängigkeit oder eines Assets ungeklärt"
mk "später"                 "cfd3d7" "Geparkt, nicht im aktuellen Meilenstein"
mk "duplikat"               "cfd3d7" "Gibt es schon"
mk "ungültig"               "cfd3d7" "Trifft nicht zu"
mk "wird nicht umgesetzt"   "cfd3d7" "Bewusst abgelehnt"

echo "Fertig: $(gh label list --limit 100 --json name --jq length) Labels im Repo."
