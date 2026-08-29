# Hosting this portfolio — Netlify and Vercel, click by click

Both are free for a site like this. Both give HTTPS automatically. Pick one and follow only that half.

Before anything: put your resume in this folder named exactly `Akshay_Kumar_Resume.pdf`. Four buttons on the site link to that filename.

---

# NETLIFY

## Route 1 — Drag and drop (no Git, no account needed to start)

Use this to see your site on a real server in under a minute.

1. Open **https://app.netlify.com/drop**
2. Open your `Portfolio` folder in File Explorer.
3. Select the files you want live — hold Ctrl and click `index.html`, `Akshay_Kumar_Resume.pdf`, `netlify.toml`, `README.md`. Drag that selection onto the Netlify Drop page.

   Don't drag the whole folder unless you've first removed `publish-to-github.bat`, `PUBLISH-STEPS.md`, and this file — Drop uploads everything you give it, and those would end up publicly downloadable. Harmless, just untidy.

4. Wait for the upload bar. Your site is live at a random address like `sparkly-otter-4f21.netlify.app`. Click it and check that the hero animation runs and the theme toggle works.
5. **Give it a proper name.** Click **Sign up** / **Claim this site** and sign in with GitHub. Then go to **Site configuration → General → Site details → Change site name** and set something like `akshay-kumar`. Your URL becomes `akshay-kumar.netlify.app`.

To update the site later you drag the files onto the site's **Deploys** tab again. That manual step is the downside of this route.

## Route 2 — Connect GitHub (recommended for Netlify)

Every `git push` redeploys automatically, and `.gitignore` keeps the helper files out for you.

1. Get the code onto GitHub first — see `PUBLISH-STEPS.md`.
2. Go to **https://app.netlify.com** and sign in with GitHub.
3. Click **Add new site → Import an existing project**.
4. Choose **GitHub**. Authorise Netlify when the popup appears. If your repo isn't in the list, click **Configure the Netlify app on GitHub** and grant access to that repo.
5. Pick your repository.
6. Build settings. This matters:
   - **Build command:** leave it **empty**
   - **Publish directory:** `.` — a single dot, meaning the repo root
   - **Branch:** `main`

   The `netlify.toml` I added already sets the publish directory, so if the fields are pre-filled correctly, don't touch them.
7. Click **Deploy site**. First build takes under a minute.
8. Rename the subdomain as in Route 1 step 5.

## Optional upgrade: a contact form that actually sends

Right now the contact form opens the visitor's email client via `mailto:` — honest, but it loses anyone who doesn't have a mail client configured. Netlify has free built-in form handling, 100 submissions a month, no backend code.

If you host on Netlify and want this, tell me and I'll wire it up — it's a small change to the form element plus a honeypot field, and submissions then appear in your Netlify dashboard and can be emailed to you. I haven't done it pre-emptively because it only works on Netlify, and it would silently break if you later moved to GitHub Pages.

---

# VERCEL

## Route 1 — Import from GitHub (the normal way)

1. Get the code onto GitHub first — see `PUBLISH-STEPS.md`.
2. Go to **https://vercel.com/signup** and choose **Continue with GitHub**. Authorise it.
3. On the dashboard click **Add New… → Project**.
4. Under **Import Git Repository**, find your repo and click **Import**. If it isn't listed, click **Adjust GitHub App Permissions** and give Vercel access to it.
5. Configure. This matters:
   - **Framework Preset:** `Other` — do not let it pick Next.js; there's no build here
   - **Root Directory:** leave as is
   - **Build and Output Settings:** leave every override **off**. Build Command empty, Output Directory empty.
6. Click **Deploy**. Watch the log; it should finish in seconds since nothing compiles.
7. You get `your-project.vercel.app`. To change it: **Settings → Domains**, or rename the project under **Settings → General → Project Name**.

From now on every push to `main` deploys to production, and every pull request gets its own preview URL — genuinely useful once you start iterating.

## Route 2 — Vercel CLI (no Git needed, but needs Node.js)

1. Install Node.js from https://nodejs.org if you don't have it — the LTS installer.
2. In File Explorer, open your `Portfolio` folder, click the address bar, type `powershell`, press Enter.
3. Run:

   ```
   npx vercel
   ```

4. It asks you to log in — press Enter and it opens a browser. Then answer the prompts:
   - Set up and deploy? **y**
   - Which scope? your account
   - Link to existing project? **n**
   - Project name? `akshay-kumar-portfolio`
   - In which directory is your code located? `./`
   - Want to modify the settings? **n**
5. It prints a preview URL. To publish to the real one:

   ```
   npx vercel --prod
   ```

---

# One thing to fix after you choose

`index.html` currently declares its canonical address as `https://akshaypatswal.github.io/` in two places — the `<link rel="canonical">` tag and the `og:url` meta tag. Those tell Google which URL is the real one and tell LinkedIn what to show when someone shares the link.

If your final home ends up being a Netlify or Vercel address instead, those two lines become wrong: search engines may keep pointing at a URL that doesn't exist, and shares can misbehave. Send me the final URL and I'll correct them — it's a two-line change.

If you host on more than one, that's fine, but pick one as the canonical home and keep the tag pointing there.

---

# Which should you actually use

For a single static HTML file with no build step, **GitHub Pages** is the best fit: `akshaypatswal.github.io` reads like a real personal domain to a recruiter, and the same repository doubles as proof of your code. Your folder is already configured for it.

**Netlify** is worth it if you want the working contact form.

**Vercel** becomes the right answer the day you build the Next.js version, because it handles builds and preview deployments that GitHub Pages can't.

---

# Troubleshooting

**Page loads but the fonts look wrong.** The three fonts load from Google Fonts. Check your network isn't blocking `fonts.googleapis.com`. The site has system-font fallbacks so it stays readable regardless.

**Resume button 404s.** `Akshay_Kumar_Resume.pdf` wasn't uploaded, or the filename differs — capital letters and underscores must match exactly.

**GitHub stats show `—`.** That's the honest fallback when the GitHub API doesn't respond. The API rate-limits unauthenticated requests by IP, so it can happen on shared networks. It'll populate on a normal connection.

**Blank white page.** Almost always the wrong publish directory. It must be the folder that directly contains `index.html`, which here is the repo root, `.`.

**Changes don't appear.** Hard-refresh with Ctrl+Shift+R. On Netlify and Vercel, also confirm the latest deploy succeeded in the dashboard.
