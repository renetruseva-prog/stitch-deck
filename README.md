# Stitch Deck

**A handheld cyberdeck for designing your own embroidery patterns, pixel by pixel, and sending them to a machine to be stitched.**

Passion project · Devine 2026–2027 · Final jury: 7 February 2027

📓 **Dev diary:** https://renetruseva-prog.github.io/stitch-deck-dev-diary/
📋 **Project board:** [GitHub Projects](https://github.com/renetruseva-prog/stitch-deck/projects)

---

## The idea

Pixel art, cross-stitch charts and crochet tapestries all start from the same thing: a grid of coloured squares. Stitch Deck is a small portable computer I build myself, with a touchscreen made for one job:

1. **Draw** a pattern on a grid with a palette and tools like fill, erase and undo
2. **Save** it as a template
3. **Browse** all your designs in a gallery
4. **Stitch** it: convert the grid into an embroidery file and send it to the machine

## Research question

> How can I design and build a handheld device with a touch-friendly pattern editor that turns a hand-drawn grid design into a machine-readable embroidery file and sends it to a real embroidery machine?

**Customer:** me, a maker who loves textile crafts and wants to design patterns without being tied to a laptop.

Full research question page: [dev diary → Research question](https://renetruseva-prog.github.io/stitch-deck-dev-diary/#research)

## Deliverables

| Format | Deliverable | Status |
|---|---|---|
| Figma file | UI design: wireframes, high-fidelity screens, clickable prototype of the editor | ⬜ Not started |
| Source code | Editor app: public GitHub repo with grid editor, palette, tools, save/load, gallery (`/src`) | ⬜ Not started |
| Export module | Grid → stitches: code that turns a grid into a .PES / .DST embroidery file | ⬜ Not started |
| Showcase video | MP4 file: a short showcase of the project and how it works | ⬜ Not started |
| PDF | Build file: costs, wiring diagram, assembly steps | ⬜ Not started |
| Blog + demo video | Process and demo: weekly dev diary, public repo with project board, final demo video | 🟨 In progress |

## Planning

| Sprint | Dates | Goal |
|---|---|---|
| Pitch | 8 Dec | Pitch presentation |
| 1 | 28 Dec – 3 Jan | Research, order parts, Figma wireframes |
| 2 | 4 – 10 Jan | Editor prototype in the browser |
| 3 | 11 – 17 Jan | Hardware + save & gallery · **Milestone 1: the editor runs on the deck** |
| 4 | 18 – 24 Jan | Grid → machine · **Milestone 2: first embroidery from the deck** |
| 5 | 25 – 31 Jan | Enclosure, power & polish · feature freeze 31 Jan |
| 6 | 1 – 5 Feb | Test presentation, demo video, hand in 5 Feb |
| ★ | 7 Feb | Final jury |

Each sprint is a GitHub **milestone**. Tasks are **issues** on the project board.

## Repository structure

```
docs/       the dev diary blog (served with GitHub Pages)
design/     Figma links, UI exports, sketches
src/        source code of the pattern editor and export module
hardware/   parts list, wiring, enclosure (.STL) files
research/   notes, benchmarks and comparisons
```

## Setting up this repo (one-time)

<details>
<summary>Steps I followed on day one</summary>

1. Create a **public** repo called `stitch-deck` on GitHub (no README, it's in here).
2. Push this folder:
   ```bash
   cd stitch-deck
   git init
   git add .
   git commit -m "Start Stitch Deck: README, blog, planning"
   git branch -M main
   git remote add origin https://github.com/renetruseva-prog/stitch-deck.git
   git push -u origin main
   ```
3. **Blog:** Settings → Pages → Deploy from a branch → `main` / `/docs` → Save.
4. **Milestones + issues:** install the [GitHub CLI](https://cli.github.com), then run `gh auth login` and `bash setup-github.sh`.
5. **Project board:** Projects tab → New project → *Board* template, called "Stitch Deck". Add all issues (in the board: `+ Add item` → type `#` and pick them, or filter `repo:renetruseva-prog/stitch-deck is:issue`). Group by milestone if you like.

</details>

## Status

🟨 **Pre-sprint.** Pitch on 8 December 2026, sprint 1 starts on 28 December.