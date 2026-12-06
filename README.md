# Portfolio (Flutter Web)

Single-page portfolio / online CV: a profile sidebar plus three tabs (About · Experience · Highlights).
All content is static JSON in `assets/data/`, and it deploys to GitHub Pages.

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

After you edit any `*_states.dart`, run `dart run build_runner build`.
After you edit `lib/l10n/*.arb`, run `flutter gen-l10n`.

## Fill in the person's data

| What | Where |
|---|---|
| Name, title, contacts, location, CV path | `assets/data/personal_info.json`. Leave `linkedIn`, `gitHub` or `cvFile` empty (`""`) to hide that button. |
| Summary, skill groups, education, languages, interests | `assets/data/about.json`. `skillGroups` is a list of `{title, items}`, so any profession fits. `courses` is a list of lines. `education` is a list, and the initials box is derived from each title. Add `"initials": "XY"` to override it. |
| Jobs (newest first) | `assets/data/experience.json`. The "Current" badge appears when `dateTo` is `Present`/`Current`, or you can set `"isCurrent": true`. |
| Highlights (Projects tab) | `assets/data/projects.json`. `links` is a list of `{label, url}`. Cards without an image show `icon` (`account_tree`, `assessment`, `school`, `insights`, `description`, `groups`, `gavel` or `trending_up`). Set `"inProgress": true` to show a "Working on it" button when there are no links. |
| Photo | `assets/images/profile.jpg` (square, at least 400 px). If it's missing, the person's initials are shown instead. |
| Project covers | `assets/images/*.png` (16:9, shown at 360×200). If one is missing, a gradient with initials is shown. |
| CV PDF | `assets/docs/<File>.pdf`, then set `cvFile` to match. |
| Colors | `lib/core/widgets/colors.dart`: `AppPalette.light` ("Ivory & Clay", the default) and `AppPalette.dark` ("Charcoal & Ember"). Visitors switch with the sun/moon button, and their choice is saved in the browser. If you change the light background, also update `web/manifest.json` and the `theme-color` in `web/index.html`. |
| Browser tab / SEO | `web/index.html` (title, description, og tags) and `web/manifest.json`. |

## Deploy

Pushing to `master` runs `.github/workflows/deploy.yml`, which analyzes, builds with `--base-href /<repo>/` and deploys
to Pages. In GitHub, set **Settings → Pages → Source: GitHub Actions**.

## Tests

`flutter test` renders every tab at 1440, 1024, 768 and 390 px wide and fails on any layout overflow.
