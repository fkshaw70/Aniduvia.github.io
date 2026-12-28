# ANIDUVIA

ANIDUVIA is an anime entertainment platform and dubbing studio website.

## Production deployment

- Public website: https://aniduvia.pages.dev/
- Source repository: https://github.com/nenovexgaming-coder/Aniduvia.github.io
- Production branch: `main`
- Hosting: Cloudflare Pages
- Framework preset: None
- Build command: leave blank
- Build output directory: `.`
- Root directory: `/`

The site is a static HTML/CSS/JavaScript single-page application. Cloudflare Pages serves the repository root directly. Do not add a framework build command unless the application is deliberately migrated and tested.

## Routing

The client-side router is in `index.html`. The `_redirects` file contains explicit rewrites for supported application paths. Preserve the explicit route list and the root `404.html`; do not replace the rules with an untested blanket catch-all.

## SEO maintenance rules

- Keep the Google Search Console verification meta tag in `index.html` unchanged unless a new verification value is supplied.
- Route titles, descriptions, canonical URLs, Open Graph metadata, Twitter metadata, robots directives, and route JSON-LD are managed by the existing `seo()` helper in `index.html`.
- The homepage contains the WebSite and Organization JSON-LD graph. Update the existing graph rather than adding duplicate entities.
- Keep `robots.txt` aligned with the public site and its sitemap.
- Keep `sitemap.xml` limited to canonical, publicly accessible URLs that return HTTP 200. Do not include fragments, private routes, or query-string search results.
- Wishlist, profile, admin, search-result, and not-found views must remain noindex as appropriate.
- Keep the current favicon files and declarations in sync. Do not rename or replace favicon assets without explicit approval.
- Keep the current Open Graph image until a verified 1200×630 image is supplied.
- Do not add unsupported business details, licensing claims, partnerships, cast credits, awards, or ratings.

## Performance and accessibility

- Preserve responsive image aspect ratios and use intrinsic dimensions where they match the image slot.
- Keep non-critical images lazy-loaded and asynchronously decoded.
- Reserve eager/high-priority loading for the primary hero artwork.
- Preserve descriptive image alternative text.
- Keep existing preconnect hints unless their target services are removed.
- Do not defer or reorder the Supabase client script without testing the application boot sequence.

## Application safety

Do not modify authentication, Supabase queries, database schema, admin behavior, route dispatch, or audio/video playback as part of SEO-only work. Do not commit service-role keys, access tokens, passwords, or private credentials. The Supabase publishable key in the frontend is designed for client use; database access must continue to rely on correctly configured Supabase Row Level Security.

## Verification before release

After every production deployment, check:

1. Homepage and supported deep links load after refresh.
2. `/robots.txt` and `/sitemap.xml` return HTTP 200.
3. The sitemap contains only canonical public URLs.
4. Wishlist, profile, admin, search and unknown routes retain their intended robots directives.
5. Login/logout, admin access, Browse, Movies, Series, Wishlist, and audio/video playback still work.
6. The Google verification meta tag and favicon declarations remain unchanged.

Do not claim indexing, rankings, rich results, or a particular Google site name/favicon without independent Google-side evidence.
