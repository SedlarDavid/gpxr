# feat: SEO audit remediation

**Status:** Ready for build
**Branch:** `feat/seo-audit-fixes`
**Type:** enhancement
**Source audit:** [`docs/seo/FULL-AUDIT-REPORT.md`](../seo/FULL-AUDIT-REPORT.md) · [`docs/seo/ACTION-PLAN.md`](../seo/ACTION-PLAN.md)
**Date:** 2026-07-18

> **Reviewed** (2026-07-18): user-flow, scope-split, and simplicity agents.
> Applied: (a) **split into 3 independently-mergeable PRs** — the safe
> og-image 404 fix must not be blocked behind the uncertain wasm-brotli
> gate; (b) **dropped the build-time version/date injection script** —
> monthly release cadence makes drift immaterial; hardcode + release
> checklist instead; (c) **downgraded the `/cs` locale-seed** to an
> optional one-liner (no success criterion needs it; the shipped v1.8.0
> language switcher already persists human locale). Verified live facts
> (COOP/COEP absent → no white-screen risk; localStorage key is
> `gpxr.locale.v1`; repo public) folded in.

---

## PR split (ship in this order)

Three loosely-coupled, each leaving the site deployable:

| PR | Scope | Depends on | Risk |
|---|---|---|---|
| **PR 1** — static assets & meta | og-image, llms.txt, crawlable link, JSON-LD, meta-desc trim, sitemap lastmod (`/` only) | none | Low |
| **PR 2** — Czech `/cs` route | prerendered Czech twin, hreflang on both routes, sitemap `/cs/` entry | PR 1 (hreflang refs trimmed meta) | Medium |
| **PR 3** — delivery headers | `staticwebapp.config.json` (cache + wasm brotli), README note | none (sequence last — gated) | Medium; **staging gate** |

Phase numbering below maps 1:1 to PR numbering.

---

## Summary

Fix the concrete SEO defects found in the 2026-07-18 audit of
`https://gpxr.sedlardavid.cz` (score 78/100). GPXR is a single-page
Flutter web app on **Azure Static Web Apps**; every SEO-relevant surface
is the **pre-JS DOM** (`<head>` + off-screen `.seo-only` block) or a
**static asset** — the Flutter canvas is invisible to all bots.

This plan lands nine changes across three risk tiers:

- **Static-asset / meta fixes** (low risk): og-image, JSON-LD enrichment,
  llms.txt, crawlable repo links, meta-description trim, sitemap lastmod.
- **Real Czech SEO surface** (medium): a prerendered `/cs` route with
  Czech `<title>`/description/`.seo-only` prose, distinct canonical,
  proper `hreflang` on both routes, two-entry sitemap.
- **Delivery / headers** (medium, needs staging validation): a committed
  `web/staticwebapp.config.json` that fixes cache-control on hashed
  assets (certain win) and attempts brotli on `canvaskit.wasm` (7.15 MB →
  ~2.65 MB), with a pre-compressed `.wasm.br` fallback if SWA won't
  compress `application/wasm` via config.

### Why (audit-verified facts)

| Fact | Evidence |
|---|---|
| `og-image.png` → **404**, referenced 4× in OG/Twitter meta | `curl` 404; absent from `web/` |
| `llms.txt` → **404** | `curl` 404 |
| `canvaskit.wasm` served **raw 7.15 MB**; `main.dart.js` served `br` (985 KB) | live headers: wasm has no `content-encoding`, js has `content-encoding: br` |
| Local brotli of wasm → **2.65 MB** (63% cut) | `brotli -q5` measured |
| **COOP/COEP NOT set in prod today**; app boots fine | live headers on `/` show neither → no white-screen risk from adding a config |
| Cache-control on hashed assets is **`max-age=30`** (should be immutable/1yr) | live headers |
| Czech localization ships (v1.8.0, `app_cs.arb`), but pre-JS DOM is **English-only** | ARB has `"appTitle": "GPXR - editor GPX tras"`; index.html is all English |
| Repo is **public**: `https://github.com/SedlarDavid/gpxr` | `gh repo view` → visibility PUBLIC |
| JSON-LD valid but missing `author`/`screenshot`/`softwareVersion` | parsed |

---

## Success Criteria

```yaml
success-criteria:
  - id: og-image-live
    desc: og-image.png returns 200 image/png at 1200x630 on staging
    verify: manual 1. Deploy to staging. 2. `curl -sI <staging>/og-image.png` shows `200` and `content-type: image/png`. 3. Confirm dimensions 1200x630.
  - id: og-image-referenced
    desc: JSON-LD screenshot + OG/Twitter image all resolve (no 404 ref)
    verify: manual Run Google Rich Results Test on the URL — no "invalid image URL" error; run FB Sharing Debugger + X Card Validator — card renders with the image.
  - id: llms-txt-live
    desc: llms.txt returns 200 text/plain (or text/markdown) at web root
    verify: manual `curl -sI <staging>/llms.txt` → 200.
  - id: jsonld-valid
    desc: JSON-LD still parses and includes author, screenshot, softwareVersion, SoftwareApplication type
    verify: python3 -c "import json,re,urllib.request; h=urllib.request.urlopen('<staging>/').read().decode(); m=re.search(r'application/ld\+json\">(.*?)</script>',h,16); d=json.loads(m.group(1)); assert 'author' in d and 'screenshot' in d and 'softwareVersion' in d and 'SoftwareApplication' in (d['@type'] if isinstance(d['@type'],list) else [d['@type']]); print('ok')"
  - id: meta-desc-length
    desc: name="description" is <=160 chars; OG/Twitter descriptions untouched
    verify: python3 -c "import re,urllib.request; h=urllib.request.urlopen('<staging>/').read().decode(); m=re.search(r'name=\"description\" content=\"([^\"]*)\"',h); assert len(m.group(1))<=160, len(m.group(1)); print('ok', len(m.group(1)))"
  - id: crawlable-repo-link
    desc: pre-JS DOM contains a followable link to the public GitHub repo (no nofollow)
    verify: python3 -c "import urllib.request; h=urllib.request.urlopen('<staging>/').read().decode(); assert 'github.com/SedlarDavid/gpxr' in h and 'nofollow' not in h.split('github.com/SedlarDavid/gpxr')[0][-120:]; print('ok')"
  - id: cs-route-live
    desc: /cs/ returns 200 with Czech <title> and Czech .seo-only prose in pre-JS HTML
    verify: python3 -c "import urllib.request; h=urllib.request.urlopen('<staging>/cs/').read().decode(); assert 'editor GPX tras' in h and 'lang=\"cs\"' in h; print('ok')"
  - id: hreflang-pair
    desc: both / and /cs/ carry self+alternate hreflang (en, cs, x-default)
    verify: manual `curl -s <staging>/` and `<staging>/cs/` — each has `<link rel="alternate" hreflang="en" ...>`, `hreflang="cs"`, `hreflang="x-default"` pointing at the correct absolute URLs.
  - id: sitemap-two-entries
    desc: sitemap lists / and /cs/ with lastmod and xhtml:link hreflang annotations
    verify: python3 -c "import urllib.request; s=urllib.request.urlopen('<staging>/sitemap.xml').read().decode(); assert '/cs/' in s and '<lastmod>' in s and 'hreflang' in s; print('ok')"
  - id: cache-immutable
    desc: hashed *.js/*.wasm/assets served Cache-Control immutable, max-age=31536000
    verify: manual `curl -sI <staging>/main.dart.js` and `.../canvaskit/canvaskit.wasm` → `cache-control` contains `immutable` and `max-age=31536000`.
  - id: wasm-brotli-or-fallback
    desc: canvaskit.wasm delivered brotli (content-encoding br, ~2.65MB) OR pre-compressed .wasm.br fallback shipped
    verify: manual `curl -sI -H 'Accept-Encoding: br' <staging>/canvaskit/canvaskit.wasm` → `content-encoding: br` AND transfer size ~2.6MB. If SWA won't compress it, verify the `.wasm.br` fallback exists and is served with `content-encoding: br`.
  - id: readme-truthful
    desc: README no longer claims "ships no provider-specific config" without noting the Azure config
    verify: grep -q "staticwebapp.config.json" README.md
  - id: app-still-boots
    desc: live app renders the editor (no white screen) after all header/config changes
    verify: manual Load staging in a browser — Flutter first-frame fires, editor UI appears, map + elevation profile work.
  - id: analyze-clean
    desc: dart analyze passes (no Dart source changes expected, but confirm)
    verify: flutter analyze
```

---

## Consumer model (who each change is for)

No bot executes the Flutter canvas. Changes target specific consumers:

| Change | Primary consumer | Executes JS? |
|---|---|---|
| og-image, meta-desc | Social bots (FB/Slack/X/LinkedIn/iMessage) | No |
| llms.txt, crawlable repo links, `.seo-only` | AI crawlers (GPTBot/ClaudeBot/Perplexity) + Googlebot | No |
| JSON-LD | Google + AI | 2nd-pass |
| `/cs` route + hreflang + sitemap | Googlebot/Bingbot | 2nd-pass |
| cache + wasm brotli | **Human first-visit (LCP)** → feeds Google CWV | Yes |

Verification is **per-consumer, not per-site** (see success criteria).

---

## Implementation

Ordered so dependencies resolve first (og-image before JSON-LD screenshot; config validated on staging before claiming the brotli win).

### Phase 1 — Static assets & meta (low risk)

#### 1.1 `web/og-image.png` (1200×630)
- Create a 1200×630 PNG: editor screenshot showing map + elevation profile + a few annotated waypoints (per the existing HTML comment at `web/index.html:4-8`).
- **File-size budget:** keep ≤ 2 MB (X caps `summary_large_image` at 5 MB; smaller = faster bot fetch). Optimize the PNG (`pngquant`/`oxipng`).
- Drop at `web/og-image.png`. No code change — tags already reference it.
- *(Depends on nothing. Blocks 1.4 screenshot + all social validators.)*

#### 1.2 `web/llms.txt`
- Root-level markdown. Single canonical product blurb (see §Single-source note). Include: what GPXR is, key features, "free / open-source / MIT", link to `https://github.com/SedlarDavid/gpxr`, note the live URL.
- Treat as **speculative** — no crawler is contractually obliged to fetch it. Low cost, plausible AI-citation upside.

#### 1.3 Crawlable repo links in `.seo-only`
- In `web/index.html` `.seo-only` `<main>` (the "Free and open source" `<p>`, `web/index.html:183-187`), add a real followable link:
  `<a href="https://github.com/SedlarDavid/gpxr">source on GitHub</a>`.
- **No `nofollow`.** Container stays off-screen; links exist for HTML-parsing crawlers only (intentional). Repo confirmed PUBLIC.

#### 1.4 JSON-LD enrichment (`web/index.html:65-94`)
- Add to the `WebApplication` block:
  - `"@type": ["WebApplication", "SoftwareApplication"]`
  - `"author": {"@type": "Person", "name": "David Sedlar", "url": "https://github.com/SedlarDavid", "sameAs": ["https://github.com/SedlarDavid"]}`
  - `"screenshot": "https://gpxr.sedlardavid.cz/og-image.png"` *(depends on 1.1)*
  - `"softwareVersion": "1.8.0"` — **hardcoded**, from `pubspec.yaml`. Add a one-line item to the release checklist to bump it alongside the version. (No build-time injection — monthly cadence makes the manual step cheaper than a script to write/maintain.)
- Do **NOT** add `aggregateRating` (no real reviews). Accept the Rich-Results "recommended field" *warning* (cosmetic, not an error) that `SoftwareApplication` triggers without a rating.

#### 1.5 Trim `name="description"` (`web/index.html:16`)
- **Scope: only `<meta name="description">`.** Leave `og:description`, `twitter:description`, JSON-LD `description`, `manifest.json` description as-is (different optimal lengths).
- Trim ~230 → ≤160 chars. **Preserve load-bearing keywords:** "GPX editor", "Garmin course-point", "Trace de Trail". Drop softer phrasing.
- Draft: `"Free open-source browser GPX editor. Edit tracks, add aid-station waypoints, analyse climbs, import Trace de Trail, export Garmin course-point GPX."` (~150 chars — tune to ≤160.)

#### 1.6 `web/sitemap.xml` — lastmod (PR 1: `/` only)
- Add `<lastmod>` to the existing `/` entry — **hardcoded** ISO 8601 date (today at ship time). Bump it as a release-checklist line when `web/` changes.
- The `/cs/` entry + `xhtml:link` hreflang annotations are added in **PR 2** (2.2), not here.

### Phase 2 — Real Czech SEO surface (medium risk)

The naive hreflang triplet on one URL is a no-op (both resolve to identical English HTML). This phase builds an actual distinct Czech URL.

#### 2.1 `web/cs/index.html` — prerendered Czech twin
- New file: a copy of `web/index.html` with the **pre-JS surface translated**:
  - `<html lang="cs">`
  - `<title>GPXR — editor GPX tras pro trailový běh a turistiku</title>` (from `app_cs.arb` `appTitle` + expansion)
  - Czech `<meta name="description">`, `og:title`, `og:description`, `twitter:*`, `og:locale content="cs_CZ"`.
  - `<link rel="canonical" href="https://gpxr.sedlardavid.cz/cs/">`
  - Czech `.seo-only` `<main>` prose — translate the English block (§1.3 file) using `app_cs.arb` terminology (e.g. "editor GPX tras", "stoupání", "nastoupáno").
- The crawler-facing win is **fully achieved by the static Czech `<head>` + `.seo-only` prose alone** — no success criterion checks the post-boot app language.
- **Optional (nice-to-have, one line):** seed the app into Czech for humans landing on `/cs/`, before `flutter_bootstrap.js`:
  ```html
  <script>try{localStorage.setItem('gpxr.locale.v1','cs')}catch(e){}</script>
  ```
  Key **confirmed** in `lib/utils/app_locale.dart:6` (`gpxr.locale.v1`, value = language code `'cs'`; `AppLocale.init()` reads it). Trivial and verified — but purely UX; the shipped v1.8.0 switcher already persists preference, so a returning visitor is unaffected. Include or skip freely.
- **Base href:** `$FLUTTER_BASE_HREF` is build-substituted. For `/cs/`, either set `<base href="/cs/">` **and** point `flutter_bootstrap.js` + assets at absolute `/` paths, or keep `<base href="/">` and mind the trailing-slash routing. **Verify asset resolution on staging before promote** (risk register).

#### 2.2 hreflang on BOTH routes
- On `web/index.html` **and** `web/cs/index.html`, add the self+alternate set:
  ```html
  <link rel="alternate" hreflang="en" href="https://gpxr.sedlardavid.cz/">
  <link rel="alternate" hreflang="cs" href="https://gpxr.sedlardavid.cz/cs/">
  <link rel="alternate" hreflang="x-default" href="https://gpxr.sedlardavid.cz/">
  ```
- Plus `og:locale:alternate` (`cs_CZ` on the en page, `en_US` on the cs page).

### Phase 3 — Delivery headers (medium; validate on staging)

#### 3.1 `web/staticwebapp.config.json` (committed; no secrets — repo is public)
- **Cache-Control (certain win):** hashed `*.js`, `*.wasm`, and Flutter asset paths → `public, max-age=31536000, immutable`. Keep `index.html` / `/cs/index.html` short-cache (`no-cache` or `max-age=30`) so deploys propagate.
- **wasm brotli (attempt):** map `.wasm` → `application/wasm` in `mimeTypes` and enable compression. **This is the unverified mechanism** — SWA does not brotli `application/wasm` by default.
- **Do NOT add COOP/COEP** — not set in prod today, app boots fine; adding them risks changing working behavior for no benefit on this single-threaded build.

#### 3.2 Staging validation of 3.1 (gate before claiming the win)
- Deploy to staging, then `curl -sI -H 'Accept-Encoding: br' <staging>/canvaskit/canvaskit.wasm`.
- **If `content-encoding: br` and ~2.6 MB** → done.
- **If still raw** → **fallback:** add a build step that pre-compresses `canvaskit.wasm` → `canvaskit.wasm.br` and configure SWA to serve it with `content-encoding: br` (or accept cache-only win and document that wasm brotli is not reachable on this SWA plan). Update `wasm-brotli-or-fallback` criterion accordingly.

#### 3.3 README truthfulness (`README.md:174-188`)
- Update the "intentionally ships no provider-specific deployment config" line to note `web/staticwebapp.config.json` exists for the Azure deployment (cache + compression), and that other hosts can ignore/replace it.

### Cross-cutting — release checklist (replaces injection script)

`softwareVersion` and sitemap `<lastmod>` are **hardcoded**, not injected (review: monthly cadence, no existing build wrapper to hook). Add **one line** to the release process, next to the existing `pubspec.yaml +N` bump:

> On release: bump `softwareVersion` in `web/index.html` + `web/cs/index.html`, and `<lastmod>` in `web/sitemap.xml`, to the new version / ship date.

`grep -n 'softwareVersion\|lastmod' web/index.html web/cs/index.html web/sitemap.xml` surfaces all sites in one command.

---

## Deploy & post-deploy checklist (per task workflow §2–3)

1. `flutter build web --release --dart-define-from-file=env.json` (no wrapper needed; `web/` copies verbatim into `build/web/`).
2. E2E: load `build/web` locally / staging — **app boots, editor works** (`app-still-boots`), `/cs/` loads in Czech.
3. Deploy to **staging** via `swa deploy`.
4. Run staging validators:
   - `curl` headers: wasm `content-encoding`, cache-control immutable, og-image 200, llms.txt 200, `/cs/` Czech title.
   - Google Rich Results Test (JSON-LD).
   - **Force social re-scrape** (the current 404 og-image is cached negatively): FB Sharing Debugger, LinkedIn Post Inspector, X Card Validator — else previews stay broken for weeks.
5. Promote to production; re-run the header curls on prod.
6. Bump build number if the deploy flow requires (`pubspec.yaml` `+N`).
7. Merge `feat/seo-audit-fixes` → `main`; `git branch -d feat/seo-audit-fixes` (local only).

---

## Single-source-of-truth note

After this plan there are **5** product descriptions: `.seo-only` prose, JSON-LD `description`, `llms.txt`, `manifest.json`, meta/OG. They drift independently. **Nominate the `.seo-only` English block as canonical**; when the product changes, update it and propagate. (Czech twin + `manifest` follow.) Not enforced by tooling — documented convention.

---

## Risk register

| Risk | Likelihood | Mitigation |
|---|---|---|
| SWA won't brotli `application/wasm` via config | **Medium-High** | Staging validation gate (3.2) + `.wasm.br` pre-compress fallback |
| `/cs/` base-href / asset paths break Flutter boot | Medium | Verify asset resolution on staging before promote; `app-still-boots` criterion |
| Social platforms keep serving cached 404 og-image | High | Explicit re-scrape step in deploy checklist |
| Hardcoded version/lastmod rot between releases | Low | Immaterial at monthly cadence; one-line release-checklist item |
| Committed Azure config ships to other hosts via `build/web/` | Low | Harmless dead file; README documents it |
| `SoftwareApplication` without rating → Rich Results warning | Low | Cosmetic warning, not error; accepted |

---

## Out of scope

- Firebase Hosting migration (possible future; user is on Azure due to Firebase quota). If migrated, `staticwebapp.config.json` is replaced by `firebase.json` headers — same intent, different file.
- `aggregateRating` / reviews (no real review data).
- CrUX/GSC/GA4 API credentials (would enable field-data CWV in future audits) — nice-to-have, not blocking.
- Additional content pages / blog (single-tool site stays single-purpose).

---

## Files touched

| File | Change |
|---|---|
| `web/og-image.png` | **new** — 1200×630 screenshot |
| `web/llms.txt` | **new** — AI-crawler blurb |
| `web/cs/index.html` | **new** — Czech prerendered twin |
| `web/staticwebapp.config.json` | **new** — cache + wasm compression |
| `web/index.html` | JSON-LD enrich, crawlable link, meta-desc trim, hreflang, hardcoded `softwareVersion` |
| `web/sitemap.xml` | hardcoded `lastmod` (PR 1); `/cs/` entry + xhtml:link hreflang (PR 2) |
| `README.md` | note the Azure config file (PR 3) |
| release checklist | one line: bump `softwareVersion` + `lastmod` on release |
