# build.kyleheddon.com

Static build guides, served by a small Cloudflare Worker named `build-site`.

| Page | Source |
|---|---|
| <https://build.kyleheddon.com/quail-hutch> | `quail-coop/index.html` |

A merge to `master` that changes a page runs `.github/workflows/deploy-build-site.yml`, which
copies the pages into `public/` and deploys them. The workflow also has a **Run workflow** button.

## One-time setup

The repository needs a `CLOUDFLARE_API_TOKEN` secret. The token needs:

- Account → Workers Scripts → Edit
- Zone `kyleheddon.com` → Workers Routes → Edit

The first deploy creates the `build` DNS record and its certificate.

## Adding a page

Copy it into its own folder in `build.sh`, and add its source to `paths` in the workflow.

## Trying it locally

```
./build-site/build.sh
npx wrangler@4 dev --config build-site/wrangler.jsonc
```
