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
  logo-vertical-path: brand-logo-images.at("full", default: none).at("path", default: none),
  logo-horizontal-path: brand-logo-images.at("full", default: none).at("path", default: none),
  primary: brand-color.at("primary", default: rgb("#dd0000")),
  accent: brand-color.at("red", default: rgb("#dd0000")),
  dark: brand-color.at("foreground", default: rgb("#000000")),
  light: brand-color.at("light", default: rgb("#b2b3b7")),
  surface: brand-color.at("background", default: rgb("#ffffff")),
$if(title-page)$
  title-page: $title-page$,
$endif$
  doc,
)
