# Bloody Press

Build a static site and RSS feed from Markdown with one Blood executable. Readers need no JavaScript.

[First site](docs/01-start.md) · [Writing](docs/02-writing.md) · [Publishing](docs/03-publish.md) · [Architecture · C1 and C2](https://github.com/bloody-solutions/bloody-press/blob/main/ARCHITECTURE.md) · [Pandoc benchmarks](BENCHMARKS.md)

## Build

- Linux x86-64 host and CLI target. Install [Blood 0.0.30](https://github.com/anomalyco/blood/releases/tag/v0.0.30), Clang 19 and Make. Set `BLOOD_CC` to the Clang path if versioned.
- `make check` validates the build. `make site` writes `_site/index.html`. The generated site is platform independent.
- For an existing project, review its [preset](presets/) and save it as `bloody.press` in the root. Put `build/bloody-press` on your PATH.

## CLI 0.1.0

| After `bloody-press` | Effect |
| --- | --- |
| `init "Name"` | Create the config and add a missing README |
| `new slug "Title"` | Create a draft dated today in UTC |
| `check [ROOT]` | Validate Markdown and local links without writing |
| `build [ROOT]` | Replace `_site/` after a successful build |
| `--version` | Print the CLI version |
| `benchmark` | Compare single-page builds with Pandoc |

`ROOT` defaults to the current directory. Both `check` and `build` accept `--base URL` and `--repo URL`. Errors return a non-zero status. The public API covers commands, configuration and Markdown.
