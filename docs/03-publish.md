---
title: Publishing a site
description: Deploy to GitHub Pages or use any host that serves static files.
---
# Publishing a site

Bloody Press writes a complete website to `_site/`. Links stay relative, so you can serve a project from a subdirectory or open it offline.

## GitHub Pages

In the project repository, open **Settings → Pages** and select **GitHub Actions** as the source. Set `base` in `bloody.press` to your public URL without a trailing slash. Add `repo` if you link to source code or other files outside the site.

Bloody Solutions projects can use [the shared workflow](https://bloody-solutions.github.io/.github/PUBLISHING.html) for the organisation theme and pull request checks.

For a standalone site, copy [the publication workflow](https://github.com/bloody-solutions/bloody-press/blob/683138c9b0e39963b053fec48ac67329e57aa826/.github/workflows/pages.yml) into `.github/workflows/pages.yml` in the project. Replace the local action step `- uses: ./` with the following step.

```yaml
- uses: bloody-solutions/bloody-press@683138c9b0e39963b053fec48ac67329e57aa826 # v0.1.0
```

The action builds the tool and your project in a Linux runner. The next step uploads only the generated site. The separate deployment job has permission to publish it. The example runs on pushes to `main` and supports manual runs from Actions. Adjust the branch if needed.

## Other static hosts

```sh
bloody-press check
bloody-press build --base https://example.org/project
```

Upload the contents of `_site/` to the matching location. Make the files readable by your web server. The host needs no Blood compiler, database or application server.

## RSS and drafts

The first published post adds a Blog link and `blog/index.html`. With a public base URL, readers can also subscribe to `feed.xml`. Rebuilding after the last post becomes a draft removes the archive and feed. Configure your host to remove stale files on each deployment.

## Before you publish

- Check links to other Markdown files. Include every linked guide in the site.
- Check external URLs and heading anchors in a browser.
- Review your public files and image metadata.
- Make sure drafts in a public Git repository contain nothing private.
