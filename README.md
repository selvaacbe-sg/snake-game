# Neon Serpent

A neon arcade take on Snake, built for phones first. Swipe anywhere to steer, slip through the wrap-around walls, and grab power-ups:

- **Ghost**: pass through your own tail for 6 seconds
- **Slow-mo**: time drags for 6 seconds

The snake speeds up every 3 foods. On a keyboard, use the arrow keys or WASD, and Space to pause.

It is an installable Progressive Web App (PWA): it can be added to the home screen and plays offline once loaded.

## Project layout

| Path | What it is |
| --- | --- |
| `index.html` | The whole game: markup, styles and script in one file |
| `manifest.webmanifest` | PWA manifest (name, colours, icons, screenshots) |
| `sw.js` | Service worker that caches the game for offline play |
| `icons/` | App icons: standard, maskable and Apple touch icon |
| `screenshots/` | Screenshots used in the install dialog |
| `vercel.json` | Vercel headers for the service worker and manifest |
| `scripts/` | Icon source (`icon-template.svg`) and `build-icons.sh` |

No build step and no dependencies: it is a static site.

## Run locally

```bash
npx serve .
```

Then open the address it prints. Service workers need `http://localhost` or HTTPS, not `file://`.

## Deploy to Vercel

1. Import this repository in Vercel (**Add New → Project**).
2. Keep the framework preset as **Other**. Leave the build command and output directory empty.
3. Deploy. Later pushes to `main` redeploy automatically.

Or from the command line: `npx vercel --prod`.

## Install on a device

- **Android / Chrome / Edge:** tap **Install app** on the start screen, or use the browser menu's *Install app*.
- **iPhone / iPad (Safari):** tap Share, then **Add to Home Screen**.

## Updating

After changing `index.html` or any cached asset, bump `VERSION` in `sw.js` so installed copies pick up the new files.

To change the icon, edit `scripts/icon-template.svg` and run `./scripts/build-icons.sh` (needs `rsvg-convert` and ImageMagick).
