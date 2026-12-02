# Journal

Live at **https://isaacgraper.github.io**. Every push to `main` publishes the site in about a minute.

---

## How a post looks

Every article is one Markdown file:

```markdown
---
title: "Yellow Bird"
subtitle: "The clock stops right at the middle."
unfinished: true
---

As I walked through the tiniest door a human could...

Second paragraph after a blank line.
```

| Line | Required | What it does |
| --- | --- | --- |
| `title` | yes | Headline on the front page and the article page |
| `subtitle` | no | Italic line under the title |
| `unfinished: true` | no | Shows the red "Unfinished" stamp / "unfinished" label. Delete the line when it's done |
| `image` + `caption` | no | A picture, e.g. `image: /assets/img/bird.jpg` and `caption: "Fig. 1"` |
| `author` | no | Only for pieces not written by you (e.g. `author: Claude`) |

Where the file lives decides what happens to it:

| Folder | Name | Result |
| --- | --- | --- |
| `_posts/` | `YYYY-MM-DD-slug.md` | Published. The date in the name is the post date |
| `_drafts/` | `slug.md` (no date) | Hidden. Not on the site |

The newest post becomes the big lead story on the front page; the second newest goes in the right column; the rest go into "Other News".

---

## 1. Write a new article

### From the browser (no setup)

1. Open https://github.com/isaacgraper/isaacgraper.github.io/tree/main/_posts
2. Click **Add file → Create new file**.
3. Name it with today's date and a short slug: `2026-12-03-my-new-piece.md`
4. Paste the template from "How a post looks" above and write.
5. Click **Commit changes…** → **Commit changes**.
6. Wait about a minute, then open https://isaacgraper.github.io

Works the same from the GitHub mobile app.

### From your computer

```bash
git clone https://github.com/isaacgraper/isaacgraper.github.io
cd isaacgraper.github.io

tools/new-post.sh "My New Piece"          # creates _posts/2026-12-03-my-new-piece.md
# open the file, write, save

git add . && git commit -m "My New Piece" && git push
```

---

## 2. Finish an unfinished article

1. Open the post in `_posts/` (in the browser: click the file, then the ✏️ pencil icon).
2. Keep writing.
3. When it's done, delete the line `unfinished: true`.
4. Commit. The labels disappear on the next deploy.

The date stays the same, so the post keeps its place. To bring it back to the top of the front page, rename the file with today's date (in the browser: edit the file name at the top of the editor).

---

## 3. Publish a draft

Drafts are in `_drafts/`. They have no date in the name and don't appear on the site. Lines starting with `*Draft by Claude*` are notes, remove them when you rewrite.

1. Open the draft and rewrite it in your own words.
2. Move it to `_posts/` with today's date in front:
   - **Browser:** open the draft, click the ✏️ pencil, click at the very start of the file name box and press Backspace until `_drafts/` disappears, then type `_posts/2026-12-03-` before the name (the `/` creates the folder step). Commit.
   - **Computer:** `git mv _drafts/the-modern-man.md _posts/2026-12-03-the-modern-man.md`
3. Add `unfinished: true` if it still isn't done.
4. Commit and push.

To start a new draft instead of a post: `tools/new-post.sh "Some Title" --draft`

---

## 4. Add an image

1. Put the file in `assets/img/`. In the browser: open `assets/`, **Add file → Upload files**, and drop the image. The first time, create the folder by uploading into `assets/` and then moving it, or from your computer just make the folder `assets/img/`.
2. Add to the post's top section:
   ```yaml
   image: /assets/img/your-file.jpg
   caption: "Master (aka Pookie)"
   ```

Images are shown in grayscale to match the paper.

---

## 5. Formatting cheat sheet

```markdown
*italic*            **bold**
> a quote, shown indented in italics
---                 a section break (shown as ⁂)
## A heading inside an article
[a link](https://example.com)
```

Leave a blank line between paragraphs.

---

## 6. Preview before publishing (optional)

Needs Ruby installed.

```bash
gem install jekyll jekyll-feed jekyll-seo-tag jekyll-sitemap
jekyll serve --drafts
```

Open http://localhost:4000. `--drafts` also shows the draft files.

---

## 7. If something doesn't show up

- **Post missing:** the file name must be `YYYY-MM-DD-slug.md` inside `_posts/`, and the file must start with the `---` block.
- **Old design / old text:** hard refresh (Ctrl+Shift+R, or Cmd+Shift+R on Mac).
- **Site didn't update:** check https://github.com/isaacgraper/isaacgraper.github.io/actions. A red ❌ means the build failed; open it to see which file broke it (usually a missing `---` or an unclosed `"` in the title).

---

## Where things are

| Path | What |
| --- | --- |
| `_posts/` | Published articles |
| `_drafts/` | Unpublished drafts |
| `about.md` | The About page |
| `_config.yml` | Site title, intro line, tagline |
| `index.html` | Front page layout |
| `_layouts/post.html` | Article page layout |
| `assets/style.css` | All styling |
| `assets/img/` | Images |
| `tools/new-post.sh` | Creates a new post or draft file |
