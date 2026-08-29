# Publishing this portfolio

Two ways. Pick one — you don't need both.

---

## Method A — Drag and drop (no software to install)

This is the easiest route. Everything happens in the browser.

**1. Add your resume first**

Put your resume in this folder and name it exactly:

```
Akshay_Kumar_Resume.pdf
```

Four buttons on the site link to that filename. Skip this and those buttons will 404. If you don't have a PDF yet, open the .docx in Word and use File → Save As → PDF.

**2. Create the repository**

Go to https://github.com/new

- **Repository name:** `Akshaypatswal.github.io` — this must match your username exactly, or Pages won't auto-enable
- **Visibility:** Public
- Leave "Add a README file" **unchecked**, and add no .gitignore or license

Click **Create repository**.

**3. Upload the files**

On the new empty repo page, click **Add file → Upload files**, then drag in:

- `index.html`
- `Akshay_Kumar_Resume.pdf`
- `README.md`
- `.nojekyll`

Do **not** upload `PUBLISH-STEPS.md` or `publish-to-github.bat` — those are just local helpers.

Scroll down, click **Commit changes**.

**4. Wait**

Give it one to two minutes, then open:

```
https://akshaypatswal.github.io/
```

That's your live site. No settings to change — GitHub turns Pages on automatically for a repo named after your username.

**To update later:** open the repo, click `index.html`, click the pencil icon, paste the new version, commit. Live again in about a minute.

---

## Method B — Double-click the script

If you have Git for Windows installed, do step 1 and step 2 from Method A above (add the resume, create the empty repo), then just double-click:

```
publish-to-github.bat
```

It initialises the repo, commits, sets the remote, and pushes. On the first push a browser window opens asking you to sign in to GitHub — that's Git's credential manager, it's expected. Sign in and it finishes on its own.

Run the same file again any time you want to push an update.

Don't have Git? Get it at https://git-scm.com/download/win — or just use Method A, which needs nothing.

---

## After the site is live

**On LinkedIn**, in order of how much recruiters actually notice them:

1. **Featured section** → add a link → paste the URL. This renders a clickable preview tile at the top of your profile. Highest-impact placement.
2. **Contact info → Website** → paste the URL, label it "Portfolio".
3. **Projects section** → add each project, with the live URL and the GitHub repo link.
4. **About section** → mention it in the last line.

Then post about it once. Something plain works better than something salesy — what you built, that it's vanilla JS with no framework, one screenshot, the link.

**On your resume**, put the URL in the header next to your GitHub and LinkedIn links.

---

## Still to do

- [ ] Add `Akshay_Kumar_Resume.pdf` to this folder
- [ ] Get the three project repos onto GitHub, then send me the repo names so the "View code" buttons point at the real repositories instead of your profile page
- [ ] Optional: add project screenshots so the project cards show real UI
- [ ] Optional: an Open Graph preview image so LinkedIn shares render a picture instead of plain text
