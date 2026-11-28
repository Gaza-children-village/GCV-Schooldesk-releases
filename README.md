# GCV Staff Attendance — releases and public page

- **Installers:** the [Releases](https://github.com/Gaza-children-village/GCV-Schooldesk-releases/releases) of this
  repository, published by the desktop app's CI (signed by Gaza Children Village). Installed laptops update from here.
- **Public page:** download steps and a short user guide, Arabic first and English, at
  <https://gaza-children-village.github.io/GCV-Schooldesk-releases/>. Built with VitePress from `docs/` and deployed
  by `.github/workflows/pages.yml` on every push to `main` that changes it.

## Editing the page

```bash
npm ci
npm run dev       # http://localhost:5173/GCV-Schooldesk-releases/
npm run build     # what CI builds
```

- Arabic pages: `docs/*.md`, `docs/guide/*.md`. English: the same names under `docs/en/`. Keep both in step.
- Menus, sidebar and labels: `docs/.vitepress/config.mts`. Brand colours and fonts: `docs/.vitepress/theme/brand.css`
  (the same values as the app's `resources/css/theme.css`).
- Button and page names in the guide match the app's own labels (`lang/ar`, `lang/en` in the desktop repository).
- Never put real names, ID numbers or screenshots with real data on this page: the repository is public.
