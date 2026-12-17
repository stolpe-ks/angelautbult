# angelautbult.se

Static version of angelautbult.se. Served by Caddy on the shared VPS (see the `vps` repo in Draupner-AB
for the server and its Caddyfile).

The site was WordPress on an Inleed shared hosting account that was compromised in 2026. It was rebuilt
as static HTML (a wget crawl of the live site, cleaned of WordPress leftovers, Google Analytics and
Google Fonts), so that no PHP, database or admin login exists.

## Layout

| Path | Content |
|---|---|
| `public/` | The site, served as is from `/srv/sites/angelautbult/` |

Editing content: edit the HTML under `public/` directly and deploy.

## Deployment

```
rsync -a --delete --no-owner --no-group --chmod=D755,F644 public/ root@192.165.9.81:/srv/sites/angelautbult/
```

Then check https://angelautbult.se/ in a browser.

## History

Split out on 2026-12-17 from Karl's local `sajter` repo (commit 795b864), which is kept as an archive
together with the one-off export tools and the notes on how the export was made.
