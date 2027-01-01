---
title: One README, two ways to read it
description: How we tested Bloody Press against eight Bloody Solutions projects without rewriting their guides.
author: Bloody Solutions
tag: Field notes
---
# One README, two ways to read it

A developer opens GitHub to build Bloody Linux. A reader opens the same guide on a phone to see the desktop. Both need the same commands and screenshots. Keeping separate copies makes it easy to fix one and forget the other.

## Keep the links people already use

The [Bloody Linux README](https://github.com/bloody-solutions/bloody-linux/blob/main/README.md) links to a desktop guide and a screenshot. The guide links to a benchmark written in Blood. All three links need to work after publication.

We use a small file named `bloody.press` next to the README. For the Linux project, it can look like this.

```ini
title = Bloody Linux
repo = https://github.com/bloody-solutions/bloody-linux
include = BUILD.md, DESKTOP.md, PERFORMANCE.md, PROCESS.md, PROFILES.md, SOURCES.md, BENCHMARKS.md
assets = desktop/screenshot.png, desktop/overview.png
```

The guide becomes HTML. The image stays local. The benchmark opens on GitHub, where readers can see its source and history.

## Try it on real projects

We built 47 Markdown files from eight Bloody Solutions repositories. A README in a subdirectory, a table with pipes inside code and links between guides all showed why testing one sample page was too narrow.

You can start with one file. [Build a site](../docs/01-start.md) from your existing README, then add a post when you have something worth sharing.
