---
title: Getting started
description: Build your first site from a README you already have.
---
# Getting started

Run Bloody Press in a project with a `README.md`. Your README becomes the home page. Every Markdown file in `docs/` becomes a guide.

## Install the CLI

Download the Linux x86-64 archive from [GitHub Releases](https://github.com/bloody-solutions/bloody-press/releases) or [build it from source](../README.md#build-from-source). Put the executable on your PATH.

## Build a site

```sh
cd my-project
bloody-press init "My project"
bloody-press build
```

Open `_site/index.html` locally. Add `_site/` to your project's ignore file. Keep original files outside that directory. A successful build replaces its contents, including old pages removed from the project.

> [!TIP]
> Already have a README and a docs folder? Skip init. The CLI works without a configuration file.

## Reuse other guides

For a Bloody Solutions project, copy its [preset](../presets/) into the project root as `bloody.press`. Each preset points to existing Markdown. Review the file list and change the default Pages address if you use a custom domain. The Factory preset includes the public agent instructions linked from its README.

Edit `bloody.press` at the project root. Add only the files you want to publish. The following example matches a project with an existing build guide and screenshot.

```ini
title = My project
description = Learn to build and use My project.
base = https://example.org/my-project
repo = https://github.com/example/my-project
branch = main
include = BUILD.md, reference/api.md
assets = images/desktop.png
```

- **title** defaults to the README title. **description** defaults to its opening paragraph.
- **base** sets the public HTTPS address without a trailing slash. This enables canonical links and RSS when posts exist.
- **repo** sends links to source files back to GitHub. **branch** defaults to `main`.
- **include** adds Markdown files in the order listed. Files under `docs/` follow in filename order.
- **assets** allows additional local images. Only images linked from published content are copied.

## Choose a home page

Use `home = readme` for the default guide view. Use `home = hub` for guide cards and recent posts above the README. Set `headline = A field guide | to my project` to emphasise the second line. The hub uses each guide's title and description.

Next, [write a post](02-writing.md) or [publish to GitHub Pages](03-publish.md).
