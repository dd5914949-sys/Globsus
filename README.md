# Phoebus Daylight blog

The Hugo source for **blog.phoebusdaylight.com**. Styled with the Phoebus Daylight design system (charcoal, paper and gold; Fraunces and Inter). GitHub builds and publishes it automatically.

**Only articles you choose go live.** Every article starts as a draft. `publish.bat` lists them and you pick which to publish.

## The four buttons

| File | When | What it does |
|---|---|---|
| `setup.bat` | Once | Connects this folder to your GitHub repository and uploads it |
| `publish.bat` | Whenever you want to publish | Lists all articles (LIVE / DRAFT / OUTLINE), you type the numbers to publish, it uploads. Also takes articles offline (`U 2`) and uploads other edits (`S`) |
| `new-post.bat` | To start a new article | Asks for a title, creates a draft folder and opens it |
| `preview.bat` | Optional | Shows the whole blog, drafts included, at http://localhost:1313. Needs Hugo |

## One-time setup (about 15 minutes)

1. **Install Git** if you don't have it: https://git-scm.com/download/win (or `winget install Git.Git`).
2. **Create an empty repository on GitHub**, for example `phoebus-blog`. Don't add a README. Public or private both work (private Pages needs a paid GitHub plan).
3. **Double-click `setup.bat`** and paste the repository address when asked. A GitHub sign-in window may open the first time.
4. On GitHub: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
5. Same page: **Custom domain → `blog.phoebusdaylight.com` → Save.**
6. In **Cloudflare → DNS** for phoebusdaylight.com, add a record:
   - Type `CNAME`, Name `blog`, Target `YOUR-GITHUB-USERNAME.github.io`
   - Proxy status: **DNS only** (grey cloud), at least until GitHub has issued the certificate.
7. Back on the GitHub Pages screen, tick **Enforce HTTPS** when it becomes available (up to about an hour).
8. Optional, recommended: in GitHub **Settings → Pages**, verify the domain (GitHub gives you a TXT record to add in Cloudflare). This stops anyone else claiming the subdomain.

Then run `publish.bat` and publish your first articles. Each upload rebuilds the site in 1–2 minutes (watch the **Actions** tab).

## Writing and editing

- Each article is a folder in `content/posts/` with an `index.md` file and its images.
- The top block between `---` lines holds the settings: title, description (what Google shows), tags, cover image and so on.
- Add an image: drop the file in the article's folder and write
  `{{< img src="figure-1.jpg" alt="what it shows" caption="caption" >}}`
- A missing image is hidden on the live site, and shown as a dashed box with its brief in `preview.bat`, so you can publish before every picture is ready.
- Articles marked `outline: true` are working outlines. `publish.bat` warns before publishing one.
- `publish.bat` also warns when an article links to another article that isn't live yet.

The list of images to make is in **`docs/IMAGE-BRIEFS.md`**. Research notes and target search phrases are in **`docs/RESEARCH.md`**.

## How it works

- `hugo.toml`: site settings and links back to the main site (check the Pricing/Terms/Privacy addresses match).
- `layouts/` and `assets/css/main.css`: the Phoebus look. Colours and fonts are copied from the design system tokens.
- `.github/workflows/deploy.yml`: on every push to `main`, GitHub installs Hugo 0.168.0, builds the site without drafts, and publishes it to Pages.
- `static/CNAME`: keeps the custom domain set.
- Built in for search: page titles and descriptions, canonical links, Open Graph and social cards, article structured data, `sitemap.xml`, `robots.txt` and an RSS feed at `/index.xml`.

## If something goes wrong

- **Upload failed:** check your internet connection and GitHub sign-in, then run `publish.bat` again.
- **Site didn't update:** open the repository's **Actions** tab. A red cross means the build failed; click it to see why.
- **Domain shows a 404:** check the Cloudflare CNAME and that GitHub Pages shows the custom domain as verified.
