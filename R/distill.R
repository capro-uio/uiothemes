# adapted from https://github.com/rstudio/distill/blob/master/R/create.R
# So that we can easily create new distill pages with uio themeing.
create_uio_distill_website <- function(dir,
                                       title,
                                       gh_pages = FALSE){
  uio_distill_scaffold(dir, title, gh_pages)
  rmarkdown::render_site(dir)
}


uio_distill_scaffold <- function(dir, title, gh_pages = FALSE){
  type <- "distill-uio-website"
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)

  theme_dir <- system.file(file.path("rstudio", "templates","project", type, "theme"),
                          package = "uiothemes")
  theme_files <- list.files(theme_dir)
  k <- if(!dir.exists(file.path(dir, "theme"))) dir.create(file.path(dir, "theme"))

  k <- lapply(theme_files, function(x) file.copy(file.path(theme_dir, x), file.path(dir,"theme", x)))

  render_website_template <- function(file, data = list()) {
    uiothemes_render_template(file, type = type, dir, data)
  }
  render_website_template("_site.yml", data = list(
    name = basename(dir),
    title = title,
    output_dir = if (gh_pages) "docs" else "_site"
  ))
  render_website_template("index.Rmd", data = list(title = title, gh_pages = gh_pages))
  render_website_template("about.Rmd")

  if (gh_pages)
    file.create(file.path(dir, ".nojekyll"))

  invisible(dir)
}


new_project_create_website <- function(dir, ...) {
  params <- list(...)
  create_uio_distill_website(dir,
                             params$title,
                             params$gh_pages)
}



uiothemes_render_template <- function(file, type, target_path, data = list()) {
  template <- system.file(file.path("rstudio", "templates", "project", type, file),
                          package = "uiothemes")
  template <- paste(readLines(template, encoding = "UTF-8"), collapse = "\n")
  output <- whisker::whisker.render(template, data)
  writeLines(output, file.path(target_path, file), useBytes = TRUE)
}
