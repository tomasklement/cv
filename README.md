# CV

Životopis sázený v [Typstu](https://typst.app/docs/).

## Soubory

| Soubor                 | K čemu je                                            |
| ---------------------- | ---------------------------------------------------- |
| `tomas_klement_cv.typ` | Obsah CV (texty, pozice, vzdělání, dovednosti)       |
| `template.typ`         | Vzhled: stránka, písmo, barva, funkce `cv` a `entry` |
| `Makefile`             | Zkratky pro kompilaci                                |
| `tomas_klement_cv.pdf` | Výstup; je v `.gitignore`, do gitu se neukládá       |

## Kompilace

```sh
make          # jednorázově vytvoří tomas_klement_cv.pdf
make watch    # překompiluje při každém uložení (ukončit Ctrl+C)
make clean    # smaže tomas_klement_cv.pdf
```

Totéž bez `make`:

```sh
typst compile tomas_klement_cv.typ               # -> tomas_klement_cv.pdf
typst compile tomas_klement_cv.typ jiny-nazev.pdf
typst watch tomas_klement_cv.typ
```

Při psaní se hodí nechat běžet `make watch` a mít `tomas_klement_cv.pdf` otevřené
v prohlížeči PDF, který se sám obnovuje (Náhled na macOS to umí).

## Instalace a aktualizace Typstu

```sh
brew install typst
brew upgrade typst
typst --version
```

## Úprava obsahu (`tomas_klement_cv.typ`)

Hlavička (jméno, titul, kontakty) se nastavuje nahoře v `#show: cv.with(...)`.

Sekce je nadpis první úrovně:

```typst
= Experience
```

Položka s datem (práce, škola):

```typst
#entry(
  title: "Senior Frontend Developer",
  org: "Firma",              // nepovinné
  location: "Plzeň",         // nepovinné
  date: "Jan 2019 – present",
)[
  - První bod.
  - Druhý bod.
  - _Vue 3, TypeScript_
]
```

Položka bez popisu končí prázdnými závorkami `[]`.

### Syntaxe, která se hodí

| Zápis          | Výsledek                                  |
| -------------- | ----------------------------------------- |
| `*tučně*`      | **tučně**                                 |
| `_kurzíva_`    | _kurzíva_                                 |
| `- text`       | odrážka                                   |
| `\` na konci   | zalomení řádku                            |
| `--`           | pomlčka (–)                               |
| `~`            | nezlomitelná mezera                       |
| `\@`, `\#`     | doslovný znak `@`, `#`                    |
| `// text`      | komentář                                  |
| `link("https://…")[text]` | odkaz                          |

## Úprava vzhledu (`template.typ`)

| Co                    | Kde                                             |
| --------------------- | ----------------------------------------------- |
| Barva zvýraznění      | `#let accent = rgb("#1f4e79")`                  |
| Okraje a formát       | `set page(paper: "a4", margin: ...)`            |
| Písmo a velikost      | `set text(font: ..., size: 10.5pt, lang: "en")` |
| Řádkování, zarovnání  | `set par(justify: true, leading: 0.6em)`        |
| Vzhled nadpisů sekcí  | `show heading.where(level: 1)`                  |
| Rozložení položky     | funkce `entry`                                  |

Když CV přeteče na druhou stranu, nejrychleji pomůže zmenšit `size`, `leading`
nebo svislý okraj `y`.

## Písma

```sh
typst fonts                 # seznam písem, která Typst vidí
typst fonts | grep -i libertinus
```

Šablona používá Libertinus Serif, záložní je New Computer Modern; obě jsou
součástí Typstu, není třeba nic instalovat.

## Další výstupy

```sh
typst compile tomas_klement_cv.typ tomas_klement_cv.png --ppi 200  # obrázek (jedna strana)
typst compile tomas_klement_cv.typ "tomas_klement_cv-{p}.png" --ppi 200  # obrázek pro každou stranu
typst compile tomas_klement_cv.typ --pages 1  # jen první strana
```

## Git

```sh
git status
git diff
git add tomas_klement_cv.typ template.typ
git commit -m "popis změny"
```
