# O'Driscoll Consulting Website

Single-page static site for AI training and applied AI architecture services.

## Live site

Production URL: **https://odriscollwebsite.vercel.app** (Vercel alias for this project).

## Quick launch

### 1) Deploy for free (Vercel)

From this folder, after `vercel login`:

```bash
npm run deploy
# or
./scripts/deploy.sh
```

First-time interactive setup:

```bash
npx vercel
npx vercel --prod
```

### 2) Deploy from CI (fully programmatic)

1. Create a Vercel token: Dashboard → Settings → Tokens.
2. In this repo, read **org** and **project** IDs from `.vercel/project.json` after a local `vercel link` (or from the Vercel project settings). They are not committed; add them as GitHub secrets:
   - `VERCEL_TOKEN`
   - `VERCEL_ORG_ID`
   - `VERCEL_PROJECT_ID`
3. Push to `main`; [`.github/workflows/deploy-vercel.yml`](.github/workflows/deploy-vercel.yml) runs `vercel --prod`.

Non-interactive one-off from your machine:

```bash
export VERCEL_TOKEN="..."
export VERCEL_ORG_ID="..."   # from .vercel/project.json
export VERCEL_PROJECT_ID="..."
npm run deploy:ci
```

### 3) Attach your domain (CLI or dashboard)

- **Dashboard:** Project → Settings → Domains → add your domain; copy the DNS records Vercel shows.
- **CLI (domain on your Vercel team):**

```bash
./scripts/add-domain.sh yourdomain.com
```

Then at your DNS host, add the **exact** A/CNAME records Vercel gives you and wait for SSL.

**Note:** `odriscollconsulting.com` is already used by another business. Prefer something like `odriscoll-ai.com` and update the canonical URL in `index.html`.

### 4) GitHub ↔ Vercel “Login Connection”

If `vercel` reports it cannot link the GitHub repo, connect GitHub in your Vercel account (Accounts → Login Connections). CI deploy via secrets still works without that link.

## Content edits

- Main content: `index.html`
- Styling: `styles.css`

## Recommended immediate tweaks

- Replace `hello@odriscollconsulting.com` with your real mailbox.
- Replace Calendly placeholder link.
- Replace LinkedIn placeholder with your profile/company URL.
