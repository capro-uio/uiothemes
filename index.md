# uiothemes

The goal of uiothemes is to provide branded templates for the University
of Oslo for commonly used R markdown packages. Currently the package
contains:

- Presentation template for the
  [xaringan](https://slides.yihui.org/xaringan/#1)-package  
- Tutorial template for the
  [learnr](https://rstudio.github.io/learnr/)-package  
- Website template for the
  [distill](https://rstudio.github.io/distill/website.html)-package  
- Article template for the
  [distill](https://rstudio.github.io/distill/basics.html)-package  
- Themes for the [ggplot2](https://ggplot2.tidyverse.org/)-package  
- Colour and fill scales for the
  [ggplot2](https://ggplot2.tidyverse.org/)-package

## Installation

You can install uiothemes from github

``` r

# install.packages("remotes")
remotes::install_github("Athanasiamo/uiothemes")
```

## Basic use

xaringan presentation, learnr tutorial and distill article templates
with UiO branding can be access easily using the RStudio IDE, by
selecting `File` -\> `R markdown ...` -\> `From Template`.

![](reference/figures/README-template.png)

Distill website template can be access most easily through the RStudio
IDE to create a new project. `File` -\> `New project...` -\>
`New Directory` -\> `UiO Distill Website`

![](reference/figures/README-project.png)

**Previews**

![Distill article](reference/figures//preview-article.png)

Distill article

![Xaringan presentation](reference/figures//preview-presentation.png)

Xaringan presentation

![Learnr tutorial](reference/figures//preview-tutorial.png)

Learnr tutorial

![Distill website](reference/figures//preview-website.png)

Distill website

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
```

![](reference/figures/README-unnamed-chunk-6-1.png)

``` r


ggplot(mtcars, aes(mpg, disp, colour = cyl)) +
  geom_point(size = 5) +
  scale_colour_uio(palette = "redwhite", discrete = FALSE) +
  theme_uio_dark() +
  labs(title = "The fonts and colours are UiO specific",
       subtitle = "and can provide coherent plot branding")
```

![](reference/figures/README-unnamed-chunk-6-2.png)
