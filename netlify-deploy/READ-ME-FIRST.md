# This folder is generated — don't edit anything in it

Everything here is a copy. `build-netlify-folder.bat` in the parent folder
overwrites this folder every time it runs, so any edit you make here is lost.

**Edit `index.html` in the parent folder instead.**

## The workflow

1. Edit `..\index.html`
2. Double-click `..\build-netlify-folder.bat`
3. Drag **this folder itself** onto https://app.netlify.com/drop
   — the folder, not the files inside it

That's it. Steps 2 and 3 take about twenty seconds.

## What belongs in here

- `index.html` — copied from the parent folder, with the canonical and og:url
  tags rewritten to your real Netlify address if you gave the script one
- `Akshay_Kumar_Resume.pdf` — copied from the parent folder
- `_headers` — security and caching headers; Netlify reads this on manual deploys
- `netlify.toml` — same thing for Git-connected deploys
- this file — harmless, Netlify just serves it as text

## After the first deploy

Netlify gives you a random address like `sparkly-otter-4f21.netlify.app`.
Sign in, then **Site configuration → General → Site details → Change site name**
and set something like `akshay-kumar`.

Then run `build-netlify-folder.bat` once more, this time typing your real
address at the prompt, and re-drag. That fixes the canonical URL so Google and
LinkedIn point at the right place.

## Updating later

Netlify remembers the site. To push a change, open your site in the Netlify
dashboard, go to the **Deploys** tab, and drag this folder onto the drop zone
there — it replaces the live version. Don't use the /drop page again or you'll
create a second, separate site.
