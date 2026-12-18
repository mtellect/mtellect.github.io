# Maugost Okore — Portfolio

Personal portfolio for **Maugost Okore**, Mobile Application Architect & Engineering Lead — built with Flutter Web and published at [mtellect.github.io](https://mtellect.github.io/).

## Highlights

- Flutter/Dart architecture, native iOS/Android depth (Swift/Kotlin), payments, identity/security and AI-augmented end-to-end delivery.
- Case studies for Eyewa, DeyChop, Faadaakaa and StyledByEsther plus open-source/R&D work (Dart SDK Protector, Prism VTO Engine).
- Content lives in `lib/utils/site_config.dart` and `lib/sections/featured_data.dart`.
- CV source of truth: `web/resume.pdf` (also mirrored at `assets/Maugost_Okore_CV.pdf` and linked as `https://mtellect.github.io/resume.pdf`).

## Run locally

```bash
fvm flutter pub get
fvm flutter run -d chrome
```

## Build

```bash
fvm flutter build web --release --base-href "/"
```

The GitHub Actions workflow in `.github/workflows/` builds and deploys `build/web` to GitHub Pages on pushes to `main`.

## Structure

```text
lib/
  main.dart                     app shell and section order
  utils/site_config.dart        profile, links, services, testimonials, proof, principles
  sections/                     hero, story, featured work, projects, experience, skills, contact
  widgets/                      navbar, case-study dialog, media/video helpers
assets/                         profile photo, CV mirror, project media
web/                            index.html (meta/SEO), manifest, resume.pdf
```
