# How long does one Markdown page take?

We want short rebuilds when an author edits a guide. The benchmark measures the time from starting a fresh process to writing a complete HTML page with a table of contents.

## Reproduce

Install Pandoc, build Bloody Press and run these commands from the checkout.

```sh
pandoc --version
make benchmark
```

[The harness](benchmark.blood) writes a temporary README with four sections (1,069 bytes), then one with 48 sections (12,758 bytes). Each section contains a heading, bold text, inline code, an external link, a list, a table and a fenced code example. Both programs read the same file. Each timed run executes one command.

```sh
build/bloody-press build "$root"
pandoc -f gfm -s --toc --metadata 'pagetitle=Starter guide' --wrap=none "$root/README.md" -o "$root/pandoc.html"
```

We discard the first pair and alternate execution order for 20 measured pairs per size. The timer includes process startup and file I/O. After each run the harness checks heading IDs, contents links, marked-up text, list and table content and escaped code, then removes the generated files. All checks and cleanup happen outside the timer.

## Measurements

The test ran on an AMD EPYC 9V45 host with x86-64 Linux 6.18.64. We used Bloody Press 0.1.0, Blood 0.0.30 with a generic CPU target, LLVM 19.1.7, GCC 14.2.0 and Pandoc 3.1.11.1. Times are milliseconds. Each median averages the two middle samples.

| Sections | Command | Median | Min | Max | HTML bytes |
| ---: | --- | ---: | ---: | ---: | ---: |
| 4 | Bloody Press | 7.257 | 5.785 | 19.586 | 3,958 |
| 4 | Pandoc | 45.189 | 43.368 | 74.572 | 6,214 |
| 48 | Bloody Press | 7.921 | 6.678 | 12.297 | 28,128 |
| 48 | Pandoc | 93.902 | 83.341 | 148.796 | 31,875 |

## Limits

Bloody Press had a lower median on both pages. Bloody Press discovers sources, validates links and generates a themed documentation site. Pandoc converts one document with a built-in standalone template. The byte counts cover the main HTML file only. Bloody Press also wrote a shared 8,387-byte stylesheet and a 333-byte SVG. Its single-page site therefore occupied more bytes in each case.

Pandoc supports more input formats, output formats and extensions. The test only covers their shared Markdown subset. These measurements include startup cost and say little about large multi-page sites, browser performance or RSS generation.
