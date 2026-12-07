# Stitch Deck: dev diary

Dev diary and research question page for **Stitch Deck**, my Devine passion project: a handheld cyberdeck for drawing embroidery patterns on a grid, saving them in a gallery and sending them to an embroidery machine.

- **Dev diary** (`#diary`): one entry per working day, each answering the five questions from the brief.
- **Research question** (`#research`): customer, core project statement (with a live character count) and deliverables, plus the planning and inspiration.

## Files

```
index.html   the whole site (layout, styles, rendering)
posts.js     your diary entries: the only file you edit day to day
assets/      images used in entries and on the research page
```

## Writing a new entry

1. Open `posts.js`.
2. Copy the template from the comment at the top.
3. Paste it at the **top** of the `window.POSTS = [ ... ]` list and fill it in.
4. Put any images in `assets/` and add them under `images`.
5. Commit and push:

```bash
git add .
git commit -m "Diary: day 3, touchscreen benchmarks"
git push
```

The entry appears on the site, and that day's cell on the project calendar gets stitched.

Every entry has these fields:

| Field | Brief question |
|---|---|
| `resources` | 1. Which resources did you consult? |
| `feedback` | 2. What feedback did you receive? |
| `tech` + `benchmarks` | 3. Which technologies did you investigate? Benchmarks? |
| `stuck` | 4. What difficulties did you encounter? What are you stuck on? |
| `next` | 5. Plan of action for the next step? What would you do differently? |

## Publishing on GitHub Pages

1. Push this folder to your public repo (in the root or in a `/docs` folder).
2. On GitHub, go to **Settings → Pages**.
3. Under *Build and deployment*, choose **Deploy from a branch**, pick `main` and `/ (root)` (or `/docs`), then save.
4. After a minute your blog is live at `https://YOUR-USERNAME.github.io/REPO-NAME/`.

To preview it locally, run a small server in the folder (opening the file directly works too):

```bash
python3 -m http.server
```

## To do

- [ ] Replace `YOUR-USERNAME/stitch-deck` in the GitHub link in `index.html` with your repo URL
- [ ] Add your coach's name to the research page if you like
