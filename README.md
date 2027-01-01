# Bloody Press

Bloody Press turns a repository into a static documentation site and blog. One Blood executable reads Markdown, checks local links and writes HTML, CSS and RSS. Readers need no JavaScript.

[Live site](https://bloody-solutions.github.io/bloody-press/) · [First site](docs/01-start.md) · [Writing](docs/02-writing.md) · [Publishing](docs/03-publish.md)

## Build from source

The CLI targets Linux x86-64. Install [Blood 0.0.30](https://github.com/anomalyco/blood/releases/tag/v0.0.30), Clang 19 and Make. The generated website is platform independent.

```sh
export BLOOD_CC=/usr/bin/clang-19
make check
make site
```

Open `_site/index.html` in a browser. Copy `build/bloody-press` to a directory on your PATH to use it in other projects.

For an existing Bloody Solutions project, copy its [preset](presets/) to the project root as `bloody.press`. Run `bloody-press build` from that project. Review the included files before publishing. See [benchmark results](https://github.com/bloody-solutions/bloody-press/blob/main/BENCHMARKS.md) for a comparison with Pandoc.

## CLI 0.1.0

| Command | Result |
| --- | --- |
| `bloody-press init "Project name"` | Creates `bloody.press` in the current directory and adds a README only if absent. |
| `bloody-press new slug "Title"` | Creates `blog/slug.md` as a draft dated today in UTC. |
| `bloody-press check [ROOT]` | Reads the publication and validates the Markdown without writing output. |
| `bloody-press build [ROOT]` | Replaces the generated `_site/` tree after a successful build. |
| `bloody-press --version` | Prints the CLI version. |
| `bloody-press benchmark` | Compares single-page builds with Pandoc. |

The default root is the current directory. Both `check` and `build` accept `--base URL` and `--repo URL` to override the site and repository URLs. Failures return a non-zero status.

The public interface consists of these commands, the [configuration](docs/01-start.md) and the [Markdown format](docs/02-writing.md). HTML classes and internal Blood functions may change between versions.
