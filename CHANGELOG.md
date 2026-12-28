# Changelog

What changed in each version of MathFinity, newest first. Only 2.0.0 has a release; 1.0.0 is the version in `pubspec.yaml` on the day of the first commit.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Web version: short sounds for a right answer, a wrong answer and the end of a round, with a mute button.

### Fixed

- The right answer is no longer always the smallest number on the board: wrong answers now lie on both sides of it.

### Changed

- Docs: README rewritten in plain English, with links to the web version and the downloads, a new share and support footer and a "You might also like" row of other apps.

## [2.0.0] - 2026-11-12

### Added

- Windows, macOS and Linux versions, next to Android, iPhone/iPad and the web.
- After each game, a breakdown of every question: your answer, the right answer and how long it took.
- A new icon: an infinity sign with + and × in its loops.
- Every platform is built and published automatically from each release tag.
- Docs: a Sponsor button and a support section in the README.

### Changed

- Works offline and downloads are smaller (Android 7.7 MB): the app's font is bundled and unused parts are removed.
- The Start button pulses smoothly to show where to begin.

### Fixed

- Questions no longer repeat within a game until every possible one has been asked.
- A crash on current Dart versions.
- The app's font is really used, instead of falling back to the default one.
- Docs: the contact email in the README pointed nowhere.

## [1.0.0] - 2024-03-14

### Added

- First version: a mental maths game where you solve sums against the clock, with settings and a dark theme.

[Unreleased]: https://github.com/p32929/mathfinity/compare/v2.0.0...master
[2.0.0]: https://github.com/p32929/mathfinity/releases/tag/v2.0.0
