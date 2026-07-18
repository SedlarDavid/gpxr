# GPXR — SEO Action Plan

Prioritized from the full audit (2026-07-18). Score today: **78/100**.
All file paths are in `web/` (source) — deploy via the existing Azure SWA pipeline.

---

## ✅ Shipped 2026-07-18 (PR #2, deployed to prod)

Verified live on `https://gpxr.sedlardavid.cz`:

- og-image.png → **200** (was 404) · llms.txt → **200** (was 404)
- `/cs/` Czech route live with Czech title/meta/prose · hreflang ×3 on both routes · sitemap lists `/` + `/cs/`
- JSON-LD enriched (author, screenshot, softwareVersion, SoftwareApplication) · meta-desc 147 chars · crawlable GitHub link
- Cache-Control fixed: `main.dart.js`/`*.wasm` now `max-age=86400, must-revalidate` (was 30s); `canvaskit/*` `immutable`; service worker `max-age=0`

### ⚠️ Open follow-ups

1. **wasm brotli did NOT work via config** — Azure SWA does not brotli-compress `application/wasm`; `canvaskit.wasm` still serves raw ~7.2 MB. To reclaim ~4.5 MB: pre-compress to `canvaskit.wasm.br` and serve with `content-encoding: br`, or accept it (now `immutable`-cached for repeat visits). *(Medium)*
2. **Google Search Console** — add the property, verify (DNS/HTML), submit `sitemap.xml`. Unlocks indexation status + field CWV. *(User action)*
3. **`/cs` URL↔locale sync** — the in-app switcher changes locale but not the URL. Deferrable UX polish. *(Low)*
4. **Real editor screenshot for og-image** — current card is a branded synthetic; a live editor screenshot would be richer. *(Low)*

---

## 🔴 Critical — fix immediately

### 1. Ship the missing `og:image` (broken on every share)
- **Problem:** `web/og-image.png` returns 404; referenced 4× in OG/Twitter meta. Social + chat previews render blank.
- **Fix:** Create a 1200×630 PNG (editor screenshot: map + elevation profile + a few waypoints — the HTML comment already says this). Drop at `web/og-image.png`.
- **Verify:** `curl -sI https://gpxr.sedlardavid.cz/og-image.png` → 200 `image/png`; then paste URL into a share debugger.
- **Effort:** ~15 min.

---

## 🟠 High — within 1 week

### 2. Cut / compress the initial payload (LCP risk)
- **Problem:** ~10.6 MB critical path (`main.dart.js` 3.5 MB + `canvaskit.wasm` 7.2 MB). LCP likely > 2.5 s on mobile.
- **Fix (pick what applies):**
  - Confirm Azure SWA serves `.wasm` and `.js` **brotli-compressed** (biggest single win; wasm shrinks 3–4×).
  - Evaluate Flutter **skwasm** renderer or lighter CanvasKit variant.
  - Ensure long-cache headers on the hashed Flutter assets (already have service worker — good).
- **Verify:** Re-measure transfer sizes with `curl -H 'Accept-Encoding: br' -o /dev/null -w '%{size_download}'`.
- **Effort:** 1–3 h (mostly config verification).

### 3. Add Czech i18n SEO surface (biggest growth lane)
- **Problem:** v1.8.0 ships Czech UI, but SEO is English-only on a `.cz` domain.
- **Fix:**
  - Add `hreflang` (self-ref `en`, `cs`, `x-default`).
  - Add `og:locale:alternate` = `cs_CZ`.
  - If feasible, add a Czech `.seo-only` copy block behind a lang param, or a `/cs` route with Czech meta.
- **Verify:** hreflang shows in a tag inspector; Czech test queries (`gpx editor online`, `úprava gpx trasy`) surface the domain over time.
- **Effort:** 30 min (tags) → half-day (full `/cs` route).

---

## 🟡 Medium — within 1 month

### 4. Enrich JSON-LD structured data
- Add `author`/`creator` (Person: David Sedlar, with `url` to repo/site), `screenshot` (→ og-image), `softwareVersion` ("1.8.0").
- Add `SoftwareApplication` to `@type` array alongside `WebApplication`.
- **Do NOT** add `aggregateRating` unless you have real, verifiable reviews (fabricated ratings risk a manual action).
- **Effort:** ~20 min.

### 5. Add `llms.txt` for AI crawlers
- Create `web/llms.txt` — short markdown: what GPXR is, key features, "free/open-source/MIT", link to repo. Strong AI-citation candidate.
- **Effort:** ~15 min.

### 6. Add crawlable outbound links
- In the `.seo-only` block, link to the GitHub repo ("open source / MIT") and any docs. Corroborates E-E-A-T claims for both Google and AI systems.
- **Effort:** ~10 min.

### 7. Trim meta description
- Current ~230 chars — trim to ≤160 so it doesn't truncate in SERP. Keep keyword-front-loading.
- **Effort:** ~5 min.

---

## 🟢 Low — backlog

### 8. Stamp `sitemap.xml` with `lastmod`
- Add `<lastmod>2026-07-18</lastmod>` (real deploy date). Keep single URL.
- **Effort:** ~5 min.

### 9. Configure field-data APIs for future audits
- Add a Google API key (CrUX + PSI) and verify GSC/GA4 so Core Web Vitals and indexation come from real field data next time, not lab estimates.
- **Effort:** ~30 min one-time.

---

## Expected impact

| After | Est. score |
|---|---|
| Critical + High (1–3) | ~84 |
| + Medium (4–7) | ~90 |
| + field-data verified CWV green | ~93+ |

**Fastest ROI:** #1 (og-image) and #5 (llms.txt) — under 30 min combined, directly fix a broken share experience and open AI-citation. #3 (Czech) is the highest *traffic* upside given the `.cz` domain and shipped localization.
