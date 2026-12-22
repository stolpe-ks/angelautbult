# angelautbult.se

Static version of angelautbult.se. Runs as the Dokku app `angelautbult` on the shared server (see the
`VPS` repo in Draupner-AB for the server).

The site was WordPress on an Inleed shared hosting account that was compromised in 2026. It was rebuilt
as static HTML (a wget crawl of the live site, cleaned of WordPress leftovers, Google Analytics and
Google Fonts), so that no PHP, database or admin login exists.

## Layout

| Path | Content |
|---|---|
| `public/` | The site, served as is |
| `Dockerfile`, `Caddyfile` | The Dokku app: Caddy serving `public/` on port 5000 behind Dokku's nginx |

Editing content: edit the HTML under `public/` directly and deploy.

## Deployment

```
git remote add dokku dokku@5.222.222.68:angelautbult   # once
git push dokku main
```

Then check https://angelautbult.se/ in a browser.

## History

Split out on 2026-12-17 from Karl's local `sajter` repo (commit 795b864), which is kept as an archive
together with the one-off export tools and the notes on how the export was made.
