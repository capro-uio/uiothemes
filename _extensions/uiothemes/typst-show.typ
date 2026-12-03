#show: doc => uiothemes(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(by-author)$
  authors: ($for(by-author)$(name: [$it.name.literal$]), $endfor$),
$endif$
$if(date)$
  date: [$date$],
$endif$
$if(abstract)$
  abstract: [$abstract$],
$endif$
  logo-vertical-path: brand-logo-images.at("vertical", default: none).at("path", default: none),
  logo-horizontal-path: brand-logo-images.at("horizontal", default: none).at("path", default: none),
  primary: brand-color.at("primary", default: rgb("#cc0000")),
  accent: brand-color.at("uio-red", default: rgb("#ff0000")),
  dark: brand-color.at("foreground", default: rgb("#000000")),
  light: brand-color.at("light", default: rgb("#d7d2cb")),
  surface: brand-color.at("background", default: rgb("#ffffff")),
$if(title-page)$
  title-page: $title-page$,
$endif$
  doc,
)
