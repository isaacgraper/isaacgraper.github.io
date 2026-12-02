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
| `published: false` | no | Hides the post (a draft). Delete the line to publish |
| `title` | yes | Headline on the front page and the article page |
| `subtitle` | no | Italic line under the title |
| `unfinished: true` | no | Shows the red "Unfinished" stamp / "unfinished" label. Delete the line when it's done |
| `image` + `caption` | no | A picture, e.g. `image: /assets/img/bird.jpg` and `caption: "Fig. 1"` |
| `author` | no | Only for pieces not written by you (e.g. `author: Claude`) |

All posts, finished or not, live in `_posts/` named `YYYY-MM-DD-slug.md`. The date in the name is the post date. A post with `published: false` is a draft: it stays in the folder but is not on the site.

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

Drafts are the posts in `_posts/` with `published: false` at the top.

1. Open the draft and finish it (or not: keep `unfinished: true` if you want to publish it as a work in progress).
2. Delete the line `published: false`.
3. Optional: rename the file with today's date so it lands at the top of the front page.
4. Commit. It's live in about a minute.

To start a new draft: `tools/new-post.sh "Some Title" --draft`

---

## 4. Images and GIFs (moving pictures)

Upload the file to `assets/img/`: open https://github.com/isaacgraper/isaacgraper.github.io/tree/main/assets/img, click **Add file → Upload files**, drop it, commit. `.jpg`, `.png` and `.gif` all work; GIFs keep moving, like a wizard newspaper.

Every picture is printed in old-newspaper tone (sepia, grey). Ask for colour where you want it.

**Main picture of a post.** Goes at the top of the article and on the front page:

```yaml
image: /assets/img/yellow-bird.gif
caption: "The yellow bird, caught mid-song."
image_color: true      # optional: keep the original colours
```

**Pictures inside the text.** Put this on its own line, between paragraphs:

```liquid
{% raw %}{% include photo.html src="/assets/img/door.gif" caption="Fig. 2 — the tiniest door." %}{% endraw %}
```

Options you can add inside the tag:
- `side=true` puts it on the right with the text flowing around it
- `color=true` keeps the original colours

Keep GIFs small (under ~5 MB, ~800px wide) so pages load fast.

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
jekyll serve --unpublished
```

Open http://localhost:4000. `--unpublished` also shows the drafts.

---

## 7. If something doesn't show up

- **Post missing:** the file name must be `YYYY-MM-DD-slug.md` inside `_posts/`, and the file must start with the `---` block.
- **Old design / old text:** hard refresh (Ctrl+Shift+R, or Cmd+Shift+R on Mac).
- **Site didn't update:** check https://github.com/isaacgraper/isaacgraper.github.io/actions. A red ❌ means the build failed; open it to see which file broke it (usually a missing `---` or an unclosed `"` in the title).

---

## Where things are

| Path | What |
| --- | --- |
| `_posts/` | All articles, drafts included |
| `about.md` | The About page |
| `_config.yml` | Site title, intro line, tagline |
| `index.html` | Front page layout |
| `_layouts/post.html` | Article page layout |
| `assets/style.css` | All styling |
| `assets/img/` | Images |
| `tools/new-post.sh` | Creates a new post (or draft with `--draft`) |
