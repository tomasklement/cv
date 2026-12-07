# CV

A résumé typeset with [Typst](https://typst.app/docs/).

## Files

| File                   | Purpose                                                  |
| ---------------------- | -------------------------------------------------------- |
| `tomas_klement_cv.typ` | CV content (text, positions, education, skills)          |
| `template.typ`         | Layout: page, font, colour, the `cv` and `entry` helpers |
| `Makefile`             | Build shortcuts                                          |
| `tomas_klement_cv.pdf` | Output; listed in `.gitignore`, not committed            |

## Building

```sh
make          # build tomas_klement_cv.pdf once
make watch    # rebuild on every save (stop with Ctrl+C)
make clean    # delete tomas_klement_cv.pdf
```

The same without `make`:

```sh
typst compile tomas_klement_cv.typ                  # -> tomas_klement_cv.pdf
typst compile tomas_klement_cv.typ other-name.pdf
typst watch tomas_klement_cv.typ
```

While writing, keep `make watch` running and `tomas_klement_cv.pdf` open in a
PDF viewer that reloads on change (Preview on macOS does).

## Installing and updating Typst

```sh
brew install typst
brew upgrade typst
typst --version
```

## Editing content (`tomas_klement_cv.typ`)

The header (name, title, contacts) is set at the top in `#show: cv.with(...)`.

A section is a first-level heading:

```typst
= Experience
```

A dated entry (job, school):

```typst
#entry(
  title: "Senior Frontend Developer",
  org: "Company",            // optional
  location: "Pilsen",        // optional
  date: "Jan 2019 – present",
)[
  - First point.
  - Second point.
  - _Vue 3, TypeScript_
]
```

An entry without a description ends with empty brackets `[]`.

### Useful syntax

| Markup                    | Result               |
| ------------------------- | -------------------- |
| `*bold*`                  | **bold**             |
| `_italic_`                | _italic_             |
| `- text`                  | bullet point         |
| `\` at end of line        | line break           |
| `--`                      | en dash (–)          |
| `~`                       | non-breaking space   |
| `\@`, `\#`                | literal `@`, `#`     |
| `// text`                 | comment              |
| `link("https://…")[text]` | link                 |

## Editing the layout (`template.typ`)

| What                     | Where                                           |
| ------------------------ | ----------------------------------------------- |
| Accent colour            | `#let accent = rgb("#1f4e79")`                  |
| Margins and paper size   | `set page(paper: "a4", margin: ...)`            |
| Font and size            | `set text(font: ..., size: 10.5pt, lang: "en")` |
| Line spacing, alignment  | `set par(justify: true, leading: 0.6em)`        |
| Section heading style    | `show heading.where(level: 1)`                  |
| Entry layout             | the `entry` function                            |

If the CV spills onto a second page, the quickest fix is to reduce `size`,
`leading`, or the vertical margin `y`.

## Fonts

```sh
typst fonts                 # list the fonts Typst can see
typst fonts | grep -i libertinus
```

The template uses Libertinus Serif with New Computer Modern as a fallback; both
ship with Typst, so nothing needs to be installed.

## Other outputs

```sh
typst compile tomas_klement_cv.typ tomas_klement_cv.png --ppi 200        # image (single page)
typst compile tomas_klement_cv.typ "tomas_klement_cv-{p}.png" --ppi 200  # one image per page
typst compile tomas_klement_cv.typ --pages 1                             # first page only
```

## Git

```sh
git status
git diff
git add tomas_klement_cv.typ template.typ
git commit -m "describe the change"
```
