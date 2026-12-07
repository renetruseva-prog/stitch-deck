#!/usr/bin/env bash
# Stitch Deck: fills your GitHub repo with labels, milestones (sprints) and issues.
# Run once from inside the repo folder, after the first push:
#   gh auth login            (if you haven't yet)
#   bash setup-github.sh
set -euo pipefail

REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
echo "Setting up $REPO"

# ---------- labels ----------
label() { gh label create "$1" --color "$2" --description "$3" --force >/dev/null; echo "  label: $1"; }
label research     "7FC8B0" "Research, comparisons, benchmarks"
label design       "F6B3A6" "Figma / UI design"
label software     "8CB4F5" "Editor app and export code"
label hardware     "E9604B" "Pi, screen, power, enclosure"
label machine      "E8C547" "Embroidery machine and file formats"
label docs         "C9C2D8" "Blog, README, build guide"
label presentation "1C1830" "Pitch, test and final presentation"

# ---------- milestones (one per sprint) ----------
milestone() {
  gh api "repos/$REPO/milestones" -f title="$1" -f due_on="$2T22:59:59Z" -f description="$3" >/dev/null 2>&1 \
    && echo "  milestone: $1" || echo "  milestone exists: $1"
}
milestone "Pitch"                                     "2026-12-08" "Pitch presentation"
milestone "Sprint 1: Research, ordering & design"     "2027-01-03" "Compare parts, confirm machine, order parts, Figma wireframes"
milestone "Sprint 2: Editor prototype"                "2027-01-10" "Browser prototype of the grid editor, Figma hi-fi"
milestone "Sprint 3: Hardware + save & gallery"       "2027-01-17" "Milestone 1: the editor runs on the deck"
milestone "Sprint 4: Grid to machine"                 "2027-01-24" "Milestone 2: first embroidery from the deck"
milestone "Sprint 5: Enclosure, power & polish"       "2027-01-31" "Feature freeze 31 Jan"
milestone "Sprint 6: Presentation"                    "2027-02-05" "Test presentation, demo video, hand in 5 Feb"

# ---------- issues ----------
issue() { gh issue create --title "$1" --milestone "$2" --label "$3" --body "$4" >/dev/null; echo "  issue: $1"; }

M="Pitch"
issue "Pitch presentation (8 Dec)"                         "$M" "presentation" "Present the idea, customer, core project statement and deliverables."
issue "Set up public repo, blog and project board"         "$M" "docs"         $'- [ ] Push starter repo\n- [ ] Turn on GitHub Pages (/docs)\n- [ ] Create project board\n- [ ] First diary entry'
issue "Diary: add pitch feedback"                          "$M" "docs"         "Write a diary entry with the feedback from the pitch."

M="Sprint 1: Research, ordering & design"
issue "Compare single-board computers"                     "$M" "research,hardware" "Raspberry Pi 4 vs Pi 5 vs alternatives: price, speed, power use, availability. Add a benchmark table to the diary."
issue "Compare touchscreens"                               "$M" "research,hardware" "5\"–7\" DSI vs HDMI touch displays: resolution, touch quality, price."
issue "Confirm embroidery machine + file format"           "$M" "research,machine"  "Which machine can I use? Which format does it read (.PES, .DST, ...)? How do files get onto it?"
issue "Choose the editor tech stack"                       "$M" "research,software" "Web app in a kiosk browser vs Python app vs other. Compare and decide."
issue "Order parts (by Tue 29 Dec)"                        "$M" "hardware"          "Pi, screen, power, microSD. Update the parts list in /hardware."
issue "Figma wireframes of the editor"                     "$M" "design"            "Screens: editor, palette, save dialog, gallery, send to machine."

M="Sprint 2: Editor prototype"
issue "Grid canvas: colour cells by tapping"               "$M" "software" "Configurable grid size, tap/drag to paint."
issue "Colour palette"                                     "$M" "software" "Pick and switch thread colours."
issue "Tools: fill, erase, undo"                           "$M" "software" ""
issue "Figma high-fidelity screens"                        "$M" "design"   ""
issue "Spike: write a test embroidery file"                "$M" "machine,software" "Generate a simple embroidery file from code and open it in a viewer."

M="Sprint 3: Hardware + save & gallery"
issue "Set up the Pi with the touchscreen"                 "$M" "hardware" "OS, display driver, touch calibration."
issue "Run the editor on the Pi (kiosk mode)"              "$M" "hardware,software" ""
issue "Test touch input and performance on the device"     "$M" "hardware,research" "Benchmark responsiveness and log the results in the diary."
issue "Save and load templates"                            "$M" "software" ""
issue "Gallery view"                                       "$M" "software" "Browse saved designs and pick one to stitch."

M="Sprint 4: Grid to machine"
issue "Export module: grid → embroidery file"              "$M" "software,machine" "Convert grid cells to stitches and write the machine's file format."
issue "Get the file onto the machine"                      "$M" "machine,hardware" "USB stick, cable or network: whatever the machine supports."
issue "First real stitch-out"                              "$M" "machine" "Document the result with photos in the diary."
issue "Figma clickable prototype"                          "$M" "design" ""

M="Sprint 5: Enclosure, power & polish"
issue "Model the enclosure (.STL)"                         "$M" "hardware" ""
issue "Print and fit the enclosure"                        "$M" "hardware" "Photo of each version for the diary."
issue "Battery power"                                      "$M" "hardware" ""
issue "UI polish and bug fixes"                            "$M" "software,design" ""
issue "Stitch 3 final pieces"                              "$M" "machine" ""
issue "Write the build guide (PDF)"                        "$M" "docs" "Parts list with costs, wiring diagram, assembly steps."

M="Sprint 6: Presentation"
issue "Test presentation for coach (2 or 3 Feb)"           "$M" "presentation" ""
issue "Record the demo video"                              "$M" "docs,presentation" ""
issue "Final diary post + README update"                   "$M" "docs" ""
issue "Final presentation slides"                          "$M" "presentation" ""

echo
echo "Done. Next: create the project board (see README section 'Project board')."
