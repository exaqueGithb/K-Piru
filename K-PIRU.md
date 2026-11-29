# K-Piru — unofficial Korean build for Android

Piru's Android app, rebuilt from this repository's source with the interface translated into
Korean, packaged as its own app so it can be installed **next to** the official Piru.

- **Package:** `io.github.exaquegithb.kpiru` · **Launcher name:** K-Piru · **Version:** 1.13-ko.1
  (Piru 1.13, upstream build 85)
- **Platform:** Android only (Android 9 / API 28 or newer, 64-bit ARM). iOS, watchOS and macOS
  apps cannot be installed from a file like this — use the official app there.
- **Unofficial.** The Korean localization and this Android build are by **Cleo** — X
  [@jiwxn4](https://x.com/jiwxn4) · Discord `jiwxn3` — not by Piru's developer Kirika, and not
  affiliated with or endorsed by the project. Please do not report K-Piru bugs to upstream unless
  they also happen on an official build.

## Install

1. Download the APK from [Releases](../../releases/latest).
2. Open it on the phone. Android asks to allow installing unknown apps for whichever app you open
   the file in (Files, Chrome, …) — allow it for that app, and Android warns that the developer is
   unknown. That warning is correct: this build is signed with a maintainer's own key, not with
   the key of the official app.
3. It installs alongside official Piru, which stays untouched.

**Two apps, two journals.** Being a separate package, K-Piru starts with an empty journal and
cannot read the official app's data. To bring a journal over, export it from official Piru and
import it in K-Piru (Settings ▸ Data), or share a session between the two apps.

**Updates.** Install a newer APK from Releases over the installed one; the signing key stays the
same, so it updates in place. The app's built-in "Check for updates" only looks at official
releases and has nothing to offer this build, so watch this repository's Releases instead.

## What is translated

- **4,297 strings** across the four string catalogs: app 3,947, widget 176, live activity 134,
  watch app 40. The Android APK carries the app catalog's strings plus the three
  launcher-shortcut labels.
- Korean is offered in **Settings ▸ Language** next to the languages upstream ships; with the
  phone set to Korean the app opens in Korean.
- **Substance titles are Korean where KJournal's Korean list names them** — 136 substances,
  including 디펜히드라민, 카페인, 케타민 and 알프라졸람. The rest, mostly research chemicals and
  code names like 2C-B or MDMA, keep their canonical name, as they do in every language. The
  titles come from the app (`KoreanSubstanceNames.swift`) because the bundled database is
  upstream's and checksum-pinned; their source is the Korean substance list the KJournal Android
  app ships (`assets/Substances.json`, mapped through `KJournal/KJournal-iOS`
  `port/i18n/substance_names.ko.json`). Search finds a substance by either its Korean or its
  English name, and Settings ▸ **English Substance Names** puts every title back to canonical.
- **Substance descriptions and dose tables stay English.** They come from the bundled database,
  which has no Korean prose; the interface around them is Korean.
- Style and terminology decisions are in [`localization/KO_STYLE.md`](localization/KO_STYLE.md).

## Reporting a translation problem

Open an issue here with the screen it appears on and the text you expected (a screenshot helps).
Upstream's issue tracker is the wrong place for these.

## Source, license and credit

- **Piru** © Kirika — [github.com/kageroumado/piru](https://github.com/kageroumado/piru) ·
  [kagerou.glass](https://kagerou.glass) · [Discord](https://discord.gg/hbpMZhPSdx).
  Piru is licensed **GPL-3.0**; the license text is in [LICENSE](LICENSE).
- This repository holds the **complete corresponding source** of every release here, in two
  commits: upstream's release tree at its `v1.13` tag (`50b5b18`, Piru 1.13), then everything
  K-Piru adds on top. A diff against that first commit shows exactly what this build changes.
- This build changes only these things:
  1. the Korean localization;
  2. a separate Android application ID and launcher name, so it installs beside the official app;
  3. a version string that names this build (`1.13-ko.1`);
  4. the GitHub Actions workflow and scripts that build the APK on a hosted runner;
  5. a **Korean Build** section in Settings ▸ About that names the maintainer (X `@jiwxn4`,
     Discord `jiwxn3`) and links this repository;
  6. Korean substance titles for the 136 substances KJournal's Korean substance list names.
- Substance data shown in the app comes from TripSit, PsychonautWiki, DailyMed, PubChem,
  Erowid (PIHKAL/TIHKAL), DEA Orange Book, dose.wiki and Wikidata, with per-field citations; the
  full list and licenses are in the app under Settings ▸ About ▸ Licenses.
- The Korean translation is meant to be offered upstream as a pull request. If upstream ships
  Korean in official Piru, this build stops being necessary.
- **Credit.** The Korean translation and this packaging are by Cleo: X
  [`@jiwxn4`](https://x.com/jiwxn4), Discord `jiwxn3`. Piru's code, design and substance data are
  Kirika's; this repository only adds the localization and the Android packaging described above.

## Building it yourself

Actions ▸ **Android APK (source build)** ▸ *Run workflow*, and give it the version to stamp
(`1.13-ko.1`; the workflow passes it to `stage.py` as `PIRU_LOCAL_MARKETING_VERSION`). The run
builds the release APK unsigned and uploads it as an artifact; sign it with any key
(`android/tools/sign-apk.sh`) and install. The key used for the releases published here is not in the repository — a release
signed with another key cannot update an installed K-Piru, only sit beside it.

The build takes roughly two and a half hours on a macOS runner.

## Known differences from the official app

- Links that open official Piru (`kagerou.glass/piru/log`, `/piru/open`) cannot verify this
  package's signature, so they open in the browser instead of in K-Piru. `piru://` links work.
- The launcher icon and in-app branding still say Piru; only the launcher label says K-Piru.
