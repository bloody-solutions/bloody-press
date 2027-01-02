# Bloody Press

## C1 · System context

```mermaid
flowchart TD
  A["Author"] -->|writes Markdown| R["Project repository"]
  A -->|checks and builds| P["Bloody Press"]
  P -->|reads publication| R
  P -->|generates pages for| H["Static host"]
  V["Reader"] -->|requests pages and feed| H
```

## C2 · Containers

```mermaid
flowchart TD
  I[("Markdown, assets and bloody.press")] -->|source files| B["Blood CLI"]
  B -->|reports invalid links| C["Shell or CI runner"]
  B -->|writes validated output| O[("_site directory")]
  C -->|deploys output| H["Static web server"]
  H -->|HTML, CSS and RSS| R["Browser or feed reader"]
```
