# GPXR — Full SEO Audit Report

**Site:** https://gpxr.sedlardavid.cz
**Audited:** 2026-07-18
**Business type:** Free/open-source web application (SaaS-adjacent tool) — single-page Flutter web app
**Crawl scope:** 1 indexable URL (SPA; site is a single route)

---

## Executive Summary

**Overall SEO Health Score: 78 / 100** — Good.

GPXR is a well-built single-page Flutter web app with unusually strong on-page SEO for a canvas-rendered SPA: it ships a hidden but crawler-visible semantic `<main>` block with real H1/H2 copy, valid JSON-LD, complete OG/Twitter meta, HSTS, and clean security headers. The score is held back by three concrete defects (a 404 social image referenced in every share tag, a huge JS/wasm payload with real Core Web Vitals risk, and no AI-crawler file) plus an English-only footprint despite the app now shipping Czech localization (v1.8.0).

### Top 5 Critical / High Issues
1. **`og-image.png` returns 404** — referenced 4× in OG/Twitter meta. Every social + chat share renders a broken/blank card. *(High)*
2. **~10.6 MB initial payload** (`main.dart.js` 3.5 MB + `canvaskit.wasm` 7.2 MB) — LCP is gated on wasm download + Flutter first-frame. Real CWV risk on mobile/slow links. *(High)*
3. **Content is invisible to crawlers until first-frame; primary UI is `<canvas>`** — the `.seo-only` block is the *only* thing bots index. Good that it exists, but the whole ranking surface rests on one hidden div. *(High)*
4. **No `llms.txt`** (404) — no guidance for AI crawlers (ChatGPT, Perplexity, Claude) despite the app being a strong AI-citation candidate ("free browser GPX editor"). *(Medium-High)*
5. **English-only SEO despite Czech localization shipping in v1.8.0** — no `hreflang`, no `cs` meta, no `og:locale:alternate`. Czech search traffic (`gpx editor online`, `úprava gpx`) is unaddressed. *(Medium-High)*

### Top 5 Quick Wins
1. Generate & deploy `og-image.png` (1200×630) into `web/` — file already referenced, just missing. **~15 min.**
2. Add `llms.txt` at web root. **~15 min.**
3. Add `aggregateRating`, `screenshot`, and `author`/`creator` to the JSON-LD. **~20 min.**
4. Add `hreflang` + `og:locale:alternate` for `cs` (self-referential `en`/`cs`). **~30 min.**
5. Expand `sitemap.xml` with `lastmod`; keep single URL but stamp real date. **~5 min.**

---

## Technical SEO

| Check | Result |
|---|---|
| HTTPS | ✅ HTTP/2, valid cert |
| HSTS | ✅ `max-age=10886400; includeSubDomains; preload` |
| Security headers | ✅ `x-content-type-options`, `x-xss-protection`, `x-frame`/`referrer-policy: same-origin`, `x-dns-prefetch-control` |
| TTFB | ✅ **0.44 s** (fast static host — Azure SWA) |
| robots.txt | ✅ Present, `Allow: /`, sitemap referenced |
| sitemap.xml | ⚠️ Valid but minimal — 1 URL, **no `lastmod`** |
| Canonical | ✅ `https://gpxr.sedlardavid.cz/` self-referential |
| `robots` meta | ✅ `index,follow,max-image-preview:large,max-snippet:-1` |
| Mobile viewport | ✅ Present, responsive meta correct |
| Service worker | ✅ `flutter_service_worker.js` 200 (offline/caching) |
| Preconnect/dns-prefetch | ✅ Tile providers warmed (OSM, OpenTopo, Mapy) |

**Crawlability:** Good — nothing blocked. **Indexability:** The concern is *renderability*: Googlebot renders JS and will see the canvas, but the crawlable text is entirely the off-screen `.seo-only` `<main>`. That block is well-written, so this is mitigated, not broken. Non-JS crawlers (many AI bots) see only that block — which is actually a plus here.

**AI-crawler access:** robots.txt allows all. But **no `llms.txt`** — a missed opportunity for a tool that's a natural AI answer ("what's a free online GPX editor").

---

## Content Quality

**E-E-A-T:** Moderate.
- **Experience/Expertise:** Copy shows real domain depth (hysteresis filtering, climb categories Cat 4→HC, Garmin course-point `<sym>`/`<type>` preservation, Trace de Trail specifics). Strong topical authority signals.
- **Authoritativeness:** `<meta name="author" content="David Sedlar">` exists, but **no author entity in JSON-LD**, no About/links to the open-source repo from the crawlable HTML.
- **Trust:** MIT licence stated, "tracks never leave your browser" privacy claim — good trust signals.

**Thin content:** The single crawlable block is ~450 words of dense, non-duplicative, keyword-relevant copy — **not thin** for a tool page. No duplicate-content issues (single URL).

**Readability:** Clear, scannable, proper heading hierarchy (one H1, multiple H2). Good.

**AI-citation readiness:** High potential — the copy is factual, self-contained, and answers "what does this tool do." Adding `llms.txt` + `aggregateRating` + author entity would push this from good to excellent.

---

## On-Page SEO

| Element | Status | Notes |
|---|---|---|
| `<title>` | ✅ | "GPXR — Free online GPX route editor for trail running & hiking" — 62 chars, keyword-front-loaded. Good length. |
| Meta description | ✅ | ~230 chars — **slightly long** (>160 may truncate in SERP). Consider trimming. |
| Meta keywords | ⚠️ | Present but **ignored by Google** — harmless, not helpful. |
| H1 | ✅ | Single, keyword-rich, in `.seo-only` block. |
| Heading structure | ✅ | Logical H1→H2, no skips. |
| Internal linking | ❌ | **None** — single page, no links to repo/docs/about in crawlable HTML. |
| Canonical | ✅ | Correct. |
| Lang attribute | ✅ | `<html lang="en">` — but see i18n gap below. |

---

## Schema & Structured Data

**Current:** One valid `WebApplication` JSON-LD block. Parses cleanly.

✅ Present: `name`, `alternateName`, `url`, `description`, `applicationCategory` (SportsApplication), `applicationSubCategory`, `operatingSystem`, `browserRequirements`, `offers` (price 0), `featureList` (7 items), `inLanguage`, `isAccessibleForFree`.

❌ Missing (high-value for rich results / AI):
- **`aggregateRating`** — enables star ratings in SERP (needs real review data; don't fabricate).
- **`screenshot`** — Google surfaces app screenshots; you already reference `og-image.png`, point `screenshot` at it.
- **`author` / `creator`** — Person/Organization entity for E-E-A-T. `<meta author>` exists but isn't in structured data.
- **`softwareVersion`** — you're at v1.8.0; cheap to add.

**Validation:** No errors. Consider `SoftwareApplication` as an additional `@type` (array) — some tools recognize it for app rich results more reliably than `WebApplication`.

---

## Performance (Core Web Vitals)

⚠️ **No field data available** — CrUX/GSC/GA4 require API credentials (none configured). Assessment below is lab/payload-based.

| Signal | Estimate | Basis |
|---|---|---|
| TTFB | ✅ Good (~0.44 s) | Measured; Azure SWA static host |
| LCP | ⚠️ **At risk** | LCP element renders after Flutter first-frame, which is gated on downloading `main.dart.js` (3.5 MB) + `canvaskit.wasm` (7.2 MB). On 4G/mobile this likely exceeds the 2.5 s "good" threshold. |
| CLS | ✅ Likely good | Splash screen holds layout; canvas swaps in on `flutter-first-frame`. |
| INP | ✅ Likely good | Canvas app, main-thread heavy but no DOM re-layout thrash. |

**Payload breakdown (initial):**
- `main.dart.js` — **3.47 MB**
- `canvaskit.wasm` — **7.16 MB**
- `canvaskit.js` — 87 KB
- **Total critical path ≈ 10.6 MB**

**Recommendations:**
- Consider Flutter's **`--web-renderer` skwasm** or the lighter CanvasKit build to cut wasm weight, or evaluate whether the HTML renderer suffices for this UI.
- Ensure `canvaskit.wasm` is served **brotli-compressed** (verify SWA compression — wasm often compresses ~3–4×).
- The `.seo-only` copy already gives crawlers content *before* first-frame, so ranking is decoupled from LCP — but **real users** still feel the payload. This is a UX-perf issue more than a pure-SEO one.
- Add a CrUX/PSI API key to get real field CWV in future audits.

---

## Images

| Image | Status |
|---|---|
| `favicon.png` | ✅ 200, 917 B |
| `icons/Icon-192/512` (+maskable) | ✅ Referenced in manifest |
| `apple-touch-icon` | ✅ `icons/Icon-192.png` |
| **`og-image.png`** | ❌ **404** — referenced in `og:image` + `twitter:image` (4 refs total). **Critical share defect.** |

**Alt text:** N/A for crawlable HTML (no `<img>` in the SEO block — the app UI is canvas). `og:image:alt` and `twitter:image:alt` are correctly set — they just point at a missing file.

**Action:** Generate a 1200×630 PNG (editor screenshot with elevation profile + waypoints, per the HTML comment's own instruction) and deploy to `web/og-image.png`.

---

## AI Search Readiness (GEO)

| Factor | Status |
|---|---|
| AI crawler access (robots) | ✅ Allowed |
| `llms.txt` | ❌ **404 — missing** |
| Passage-level citability | ✅ Copy is factual, self-contained, chunk-friendly |
| Structured data for entity | ⚠️ Partial — no author/rating entity |
| Brand mention signals | ⚠️ Weak — single domain, no crawlable outbound to GitHub repo/social |

**Assessment:** GPXR is a **strong AI-citation candidate** — "free online GPX editor, no signup, runs locally" is exactly the kind of concrete answer LLMs surface. The `.seo-only` block is well-suited to citation. Two cheap wins: ship `llms.txt`, and add crawlable links to the open-source repo so AI systems can corroborate the "open source / MIT" claim.

---

## Internationalization Gap (site-specific)

The app shipped **Czech localization + in-app language switcher in v1.8.0** (per changelog), but the SEO layer is **English-only**:
- No `hreflang` tags (`en`, `cs`, `x-default`).
- No `og:locale:alternate` for `cs_CZ`.
- No Czech crawlable copy or Czech-targeted meta.
- Domain is `.cz` — Google will geo-associate with Czechia, so Czech-language queries are the natural growth lane and are currently unserved.

This is the single biggest **untapped opportunity**: the product already speaks Czech; the SEO surface doesn't.

---

## Scoring Breakdown

| Category | Weight | Score | Weighted |
|---|---|---|---|
| Technical SEO | 22% | 88 | 19.4 |
| Content Quality | 23% | 82 | 18.9 |
| On-Page SEO | 20% | 80 | 16.0 |
| Schema / Structured Data | 10% | 70 | 7.0 |
| Performance (CWV) | 10% | 55 | 5.5 |
| AI Search Readiness | 10% | 62 | 6.2 |
| Images | 5% | 40 | 2.0 |
| **Total** | **100%** | | **~78 / 100** |

*Performance and Images scored on lab/payload evidence only — no CrUX field data available (no API creds).*
