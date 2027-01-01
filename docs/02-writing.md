---
title: Writing in Markdown
description: Link guides, add images and take a post from draft to publication.
---
# Writing in Markdown

The same Markdown works on GitHub and on the published site. Use relative paths to the original files, including their `.md` extension.

## Start a blog post

```sh
bloody-press new first-release "Our first release"
```

Open `blog/first-release.md`. The command starts the post as a draft. Give readers a short description, then change `draft` to `false` when you want it to appear.

```markdown
---
date: 2027-01-01
author: Project team
tag: Release
description: A first look at the new command line.
draft: false
---
# Our first release

Read the [installation guide](../docs/01-start.md).
```

## Front matter

The optional opening block accepts one value per line. Use `title`, `description`, `author`, `date`, `tag` and `draft`. Quotes around values are optional. Nested YAML, arrays and multiline fields are unsupported.

A post needs a valid date in the block or a filename like `blog/2027-01-01-first-release.md`. Dates sort posts newest first. Future dates appear immediately. Use drafts to withhold unfinished posts.

> [!IMPORTANT]
> Drafts stay out of the generated site and RSS. Anyone who can read your Git repository can still see the source files.

## Markdown features

| Write | Result |
| --- | --- |
| `## Installation` | A heading with a link in the page outline |
| `[Build](../BUILD.md#tools)` | A link to another published page and section |
| `![Screen](images/main.png)` | An image relative to the Markdown file |
| `**bold**`, `*italic*`, `~~removed~~` | **bold**, *italic*, ~~removed~~ |
| `- [x] Tested` | A read-only task |

Use pipe tables, nested lists, blockquotes, alerts and fenced code blocks. Raw HTML is escaped. Use inline links instead of reference definitions. The renderer implements a practical Markdown subset. It does not implement all of CommonMark.

## Files and paths

Keep local filenames to letters, numbers, underscores, dots and hyphens. Hidden files are ignored. Images can be PNG, JPEG, GIF, WebP or AVIF. Place them inside `docs/` or `blog/`, or list them under `assets`. Each image may be up to 16 MiB and each Markdown file up to 2 MiB.

Run `bloody-press check` to catch missing local Markdown targets, links to drafts and missing images. The check leaves external URLs, source links and section anchors to the author.
