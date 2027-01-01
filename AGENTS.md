Follow the [Bloody Solutions guidelines](https://github.com/bloody-solutions/.github/blob/main/AGENTS.md). Use a local clone of that repository when offline.

- Build the CLI with Blood 0.0.30 and Clang 19 on Linux x86-64.
- Run `make check` for the type checker, lint, native tests and a check of this site's sources.
- Run `make site` and inspect the generated desktop and mobile layouts.
- Run `make benchmark` with Pandoc installed. See [measurements](BENCHMARKS.md).
- Keep application code, rendering and tests in Blood. The site works without browser scripts.
