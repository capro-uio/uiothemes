
<!-- README.md is generated from README.Rmd. Please edit that file -->

# uiothemes

<!-- badges: start -->

[![CRAN
status](https://www.r-pkg.org/badges/version/uiothemes)](https://CRAN.R-project.org/package=uiothemes)
[![R build
status](https://github.com/Athanasiamo/uiothemes/workflows/R-CMD-check/badge.svg)](https://github.com/Athanasiamo/uiothemes/actions)
[![Travis build
status](https://travis-ci.com/Athanasiamo/uiothemes.svg?branch=master)](https://travis-ci.com/Athanasiamo/uiothemes)
<!-- badges: end -->

The goal of uiothemes is to provide branded templates for the University
of Oslo for commonly used R markdown packages. Currently the package
contains:

- Presentation template for the
  [xaringan](https://slides.yihui.org/xaringan/#1)-package\
- Tutorial template for the
  [learnr](https://rstudio.github.io/learnr/)-package\
- Website template for the
  [distill](https://rstudio.github.io/distill/website.html)-package\
- Article template for the
  [distill](https://rstudio.github.io/distill/basics.html)-package\
- Themes for the [ggplot2](https://ggplot2.tidyverse.org/)-package\
- Colour and fill scales for the
  [ggplot2](https://ggplot2.tidyverse.org/)-package\
- [Quarto](https://quarto.org) formats for articles, presentations and
  PDFs

## Installation

You can install uiothemes from github

``` r
# install.packages("remotes")
remotes::install_github("Athanasiamo/uiothemes")
```

<!-- You can install the released version of uiothemes from [CRAN](https://CRAN.R-project.org) with: -->

<!-- ``` r -->

<!-- install.packages("uiothemes") -->

<!-- ``` -->

## Basic use

xaringan presentation, learnr tutorial and distill article templates
with UiO branding can be access easily using the RStudio IDE, by
selecting `File` -\> `R markdown ...` -\> `From Template`.

<img src="man/figures/README-template.png" alt="" width="50%" />

Distill website template can be access most easily through the RStudio
IDE to create a new project. `File` -\> `New project...` -\>
`New Directory` -\> `UiO Distill Website`

<img src="man/figures/README-project.png" alt="" width="50%" />

**Previews**

<div style="text-align: center;">

<div class="figure">

<img src="man/figures//preview-article.png" alt="Distill article" width="50%" />
<p class="caption">

Distill article
</p>

</div>

<div class="figure">

<img src="man/figures//preview-presentation.png" alt="Xaringan presentation" width="50%" />
<p class="caption">

Xaringan presentation
</p>

</div>

<div class="figure">

<img src="man/figures//preview-tutorial.png" alt="Learnr tutorial" width="50%" />
<p class="caption">

Learnr tutorial
</p>

</div>

<div class="figure">

<img src="man/figures//preview-website.png" alt="Distill website" width="50%" />
<p class="caption">

Distill website
</p>

</div>

</div>

### Quarto formats

The Quarto formats are a Quarto extension, so they are installed with
the Quarto CLI rather than with R:

``` bash
quarto add capro-uio/uiothemes
```

Three formats are contributed, all driven by the same `brand.yml`:

| Format               | Replaces                                  |
|----------------------|-------------------------------------------|
| `uiothemes-revealjs` | the xaringan presentation template        |
| `uiothemes-html`     | the distill article and website templates |
| `uiothemes-typst`    | nothing — branded PDF is new              |

``` yaml
---
title: "Your title"
format: uiothemes-revealjs
---
```

Presentations keep the two section-divider shorthands from the xaringan
CSS:

``` markdown
## Part one {.red}
## Part two {.black}
```

`{.no-band}` drops the black band from a single slide.

Interactive tutorials compose this extension with
[quarto-live](https://github.com/r-wasm/quarto-live) rather than using a
fourth format:

``` bash
quarto add r-wasm/quarto-live
```

``` yaml
---
format: uiothemes-html
engine: knitr
filters:
  - live
---
```

`template.qmd`, `slides.qmd`, `report.qmd` and `tutorial.qmd` in the
repository root are working starters for each.

#### Colours and fonts

Both come from [UiO’s design
manual](https://www.uio.no/english/about/designmanual/profile-elements/)
rather than from this package’s older CSS, which had drifted: it used
`#ff0000` as the red, where the manual specifies `#DD0000`.

`brand.yml` carries the full published palette — the six profile colours
and the ten supporting ones — so no shade used anywhere is invented. The
manual’s [accessibility
page](https://www.uio.no/english/about/designmanual/profile-elements/colour-palette/accessibility/)
states that `#DD0000` on white clears AA at any size but AAA only above
18pt, which matches the measured 5.15:1; the seal red `#B60000` is
7.03:1 and carries anything needing AAA. Dark mode uses the palette’s
Light red `#FB6666` (5.96:1).

The profile typefaces, Swiss 721 and Suisse BP Serif, are licensed and
cannot be redistributed, so the formats use the free usage fonts the
manual nominates instead: Arial for headings, Helvetica for web body
text and Times New Roman for body text in PDFs. Georgia, which the older
CSS used for headings, is not a UiO typeface.

### ggplot2 branding

The ggplot branding is applied through themes and scales.

``` r
library(uiothemes)
library(ggplot2)

ggplot(mtcars, aes(mpg, disp, colour = cyl)) +
  geom_point(size = 5) +
  scale_colour_uio(discrete = FALSE) +
  theme_uio() +
  labs(title = "The fonts and colours are UiO specific",
       subtitle = "and can provide coherent plot branding")
#> Warning: The `size` argument of `element_line()` is deprecated as of ggplot2 3.4.0.
#> ℹ Please use the `linewidth` argument instead.
#> ℹ The deprecated feature was likely used in the uiothemes package.
#>   Please report the issue to the authors.
#> This warning is displayed once per session.
#> Call `lifecycle::last_lifecycle_warnings()` to see where this warning was
#> generated.
```

<img src="man/figures/README-unnamed-chunk-6-1.png" alt="" width="100%" />

``` r

ggplot(mtcars, aes(mpg, disp, colour = cyl)) +
  geom_point(size = 5) +
  scale_colour_uio(palette = "redwhite", discrete = FALSE) +
  theme_uio_dark() +
  labs(title = "The fonts and colours are UiO specific",
       subtitle = "and can provide coherent plot branding")
```

<img src="man/figures/README-unnamed-chunk-6-2.png" alt="" width="100%" />
