// Import the rendercv function and all the refactored components
#import "@preview/rendercv:0.3.0": *

// Apply the rendercv template with custom configuration
#show: rendercv.with(
  name: "Ivan Lykov",
  title: "Ivan Lykov's CV",
  footer: context { [#emph[Ivan Lykov -- #str(here().page())\/#str(counter(page).final().first())]] },
  top-note: [],
  locale-catalog-language: "en",
  page-size: "us-letter",
  page-top-margin: 0.7in,
  page-bottom-margin: 0.7in,
  page-left-margin: 0.7in,
  page-right-margin: 0.7in,
  page-show-footer: false,
  page-show-top-note: true,
  colors-body: rgb(0, 0, 0),
  colors-name: rgb(0, 0, 0),
  colors-headline: rgb(0, 0, 0),
  colors-connections: rgb(0, 0, 0),
  colors-section-titles: rgb(0, 0, 0),
  colors-links: rgb(0, 0, 0),
  colors-footer: rgb(128, 128, 128),
  colors-top-note: rgb(128, 128, 128),
  typography-line-spacing: 0.6em,
  typography-alignment: "justified",
  typography-date-and-location-column-alignment: right,
  typography-font-family-body: "XCharter",
  typography-font-family-name: "XCharter",
  typography-font-family-headline: "XCharter",
  typography-font-family-connections: "XCharter",
  typography-font-family-section-titles: "XCharter",
  typography-font-size-body: 10pt,
  typography-font-size-name: 25pt,
  typography-font-size-headline: 10pt,
  typography-font-size-connections: 10pt,
  typography-font-size-section-titles: 1.2em,
  typography-small-caps-name: false,
  typography-small-caps-headline: false,
  typography-small-caps-connections: false,
  typography-small-caps-section-titles: false,
  typography-bold-name: false,
  typography-bold-headline: false,
  typography-bold-connections: false,
  typography-bold-section-titles: true,
  links-underline: true,
  links-show-external-link-icon: false,
  header-alignment: center,
  header-photo-width: 3.5cm,
  header-space-below-name: 0.7cm,
  header-space-below-headline: 0.7cm,
  header-space-below-connections: 0.7cm,
  header-connections-hyperlink: true,
  header-connections-show-icons: false,
  header-connections-display-urls-instead-of-usernames: true,
  header-connections-separator: "|",
  header-connections-space-between-connections: 0.4cm,
  section-titles-type: "with_full_line",
  section-titles-line-thickness: 0.5pt,
  section-titles-space-above: 0.5cm,
  section-titles-space-below: 0.3cm,
  sections-allow-page-break: true,
  sections-space-between-text-based-entries: 0.15cm,
  sections-space-between-regular-entries: 0.42cm,
  entries-date-and-location-width: 4.5cm,
  entries-side-space: 0cm,
  entries-space-between-columns: 0.1cm,
  entries-allow-page-break: false,
  entries-short-second-row: false,
  entries-summary-space-left: 0cm,
  entries-summary-space-above: 0.08cm,
  entries-highlights-bullet:  text(13pt, [•], baseline: -0.6pt) ,
  entries-highlights-nested-bullet:  text(13pt, [•], baseline: -0.6pt) ,
  entries-highlights-space-left: 0cm,
  entries-highlights-space-above: 0.08cm,
  entries-highlights-space-between-items: 0.08cm,
  entries-highlights-space-between-bullet-and-text: 0.3em,
  date: datetime(
    year: 2025,
    month: 12,
    day: 5,
  ),
)


= Ivan Lykov

#connections(
  [Moscow, Russia],
  [nfrmtk.aka.fkfka\@gmail.com],
  [#link("https://t.me/f4koffka", icon: false, if-underline: false, if-color: false)[t.me/f4koffka]],
  [#link("https://github.com/nfrmtk", icon: false, if-underline: false, if-color: false)[github.com\/nfrmtk]],
  [#link("tel:+79163006456", icon: false, if-underline: false, if-color: false)[+7 916 300-64-56]],
  [19.01.2002],
)


== Education

#education-entry(
  [
    #strong[MIPT], Masters in Computer Science -- Moscow
  ],
  [
    Sept 2024 – May 2026
  ],
  main-column-second-row: [
    - Thesis: Hybrid Hash Join implementation in YDB
  ],

)

#education-entry(
  [
    #strong[YSDA], Computer Science -- Moscow
  ],
  [
    Sept 2024 – May 2026
  ],

)

#education-entry(
  [
    #strong[NUST MISIS], Bachelors in Applied Mathematics -- Moscow
  ],
  [
    Sept 2020 – May 2024
  ]
)

== Experience

#regular-entry(
  [
    #strong[Database SWE], GaussDB, Huawei -- Moscow

  ],
  [
    October 2026 – Present
  ],
  main-column-second-row: [
    - Found and fixed a correctness bug where some SQL queries returned incorrect results
  ],
)

#regular-entry(
  [
    #strong[C++ Seminar Instructor], HSE University -- Moscow
  ],
  [
    September 2026 – October 2026
  ],
  main-column-second-row: [
    - Taught seminars for the advanced track of the Applied Mathematics and Informatics program
  ],
)

#regular-entry(
  [
    #strong[Database SWE], YDB, Yandex -- Moscow

  ],
  [
    December 2025 – August 2026
  ],
  main-column-second-row: [
    - Developed a new index type to reduce query latency, achieving a 30% latency improvement on the ClickBench benchmark and 2× walltime speedup on client's timeseries queries
      - Studied index design in the most popular OLAP systems (ClickHouse, DuckDB, Snowflake), and built one similar to ClickHouse's
    - Increased observability by adding per-query statistics to the developer UI
  ],
)

#regular-entry(
  [
    #strong[Database SWE Intern], YDB, Yandex -- Moscow

  ],
  [
    August 2025 – November 2025

  ],
  main-column-second-row: [
    - Implemented a new hash join operator:
      - Studied join implementations in ClickHouse, DuckDB, TiDB, and Postgres before designing the operator
      - ~2× faster than its predecessor at the operator level without spilling, ~6× faster with spilling to disk
      - Yields 10% end-to-end query latency improvement on the TPC-H s10k benchmark (sum of all 22 query latencies)
      - Consumes 2–10× less RAM
      - Eliminates OOM errors caused by unbounded memory growth in the predecessor
  ],
)


== Misc

All my contributions to YDB are available in the YDB repository #link("https://github.com/ydb-platform/ydb/pulls/nfrmtk")[here].

Upstream C++ contributions: #link("https://github.com/apache/arrow/pull/50270")[Apache Arrow] — sort_indices correctness fix for temporal types; #link("https://github.com/llvm/llvm-project/pull/105647")[LLVM/Clang] — diagnostics fix for const-reference lambda capture (2024).

