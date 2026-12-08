#!/usr/bin/env bash
# Sätter upp etiketter, milestones, GitHub Project och egna fält.
# Kör från repots rotmapp:   bash scripts/setup-github-project.sh
# Krav: GitHub CLI (gh) inloggad med project-behörighet:
#   gh auth login
#   gh auth refresh -s project
set -euo pipefail

REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
OWNER=${REPO%%/*}
PROJECT_TITLE="Kappahl Second Hand"

echo "Repo: $REPO"

# ---------- Etiketter ----------
echo "Skapar etiketter..."
gh label create story     --color 0E8A16 --description "User story"            --force
gh label create security  --color B60205 --description "Missbruksberättelse"   --force
gh label create use-case  --color 5319E7 --description "Use case"              --force
gh label create design    --color F9D0C4 --description "Skiss, wireframe, prototyp" --force
gh label create docs      --color 0075CA --description "Dokumentation"         --force
gh label create bug       --color D73A4A --description "Fel"                   --force
gh label create frontend  --color 1D76DB --description "React"                 --force
gh label create backend   --color 006B75 --description ".NET API"              --force
gh label create infra     --color 666666 --description "CI/CD, Docker, drift"  --force

# ---------- Milestones ----------
echo "Skapar milestones..."
gh api "repos/$REPO/milestones" -f title="Del A – Förstå kunden"   -f due_on="2026-12-06T22:59:00Z" >/dev/null || echo "  (finns redan)"
gh api "repos/$REPO/milestones" -f title="Del B – Bygg och leverera" -f due_on="2026-12-13T22:59:00Z" >/dev/null || echo "  (finns redan)"

# ---------- Project ----------
echo "Skapar project..."
PROJECT_NUMBER=$(gh project create --owner "$OWNER" --title "$PROJECT_TITLE" --format json -q .number)
gh project link "$PROJECT_NUMBER" --owner "$OWNER" --repo "$REPO"
echo "Project nummer: $PROJECT_NUMBER"

# ---------- Egna fält ----------
echo "Skapar fält..."
gh project field-create "$PROJECT_NUMBER" --owner "$OWNER" --name "Priority" \
  --data-type SINGLE_SELECT --single-select-options "Must,Should,Could,Won't"
gh project field-create "$PROJECT_NUMBER" --owner "$OWNER" --name "Size" \
  --data-type SINGLE_SELECT --single-select-options "XS,S,M,L,XL"
gh project field-create "$PROJECT_NUMBER" --owner "$OWNER" --name "Type" \
  --data-type SINGLE_SELECT --single-select-options "Epic,Story,Missbruksberättelse,Task,Design,Docs,Bug"
gh project field-create "$PROJECT_NUMBER" --owner "$OWNER" --name "Role" \
  --data-type SINGLE_SELECT --single-select-options "Butikspersonal,Samordnare,Admin,Alla"

echo
echo "Klart! Gör resten i webbläsaren (går inte via gh):"
echo "  1. Status-fältet: ändra alternativen till Backlog, Ready, In progress, In review, Done"
echo "  2. Lägg till fältet Iteration (1 vecka): 'Del A – v49' och 'Del B – v50'"
echo "  3. Skapa vyerna: Board, Tabell per epic, Roadmap, Must"
echo "  4. Workflows: 'Item added' -> Backlog, 'Pull request merged' -> Done"
echo "  https://github.com/users/$OWNER/projects/$PROJECT_NUMBER"
