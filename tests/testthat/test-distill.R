describe("uio_distill_retheme()", {
  it("overwrites distill's templates with the UiO themed ones", {
    site <- withr::local_tempdir()

    uio_distill_retheme(site, "My Site")

    expect_true(all(file.exists(file.path(
      site,
      c("_site.yml", "index.Rmd", "about.Rmd")
    ))))
    expect_true(file.exists(file.path(site, "theme", "uio-distill.css")))
    yml <- readLines(file.path(site, "_site.yml"))
    expect_true(any(grepl('title: "My Site"', yml, fixed = TRUE)))
    expect_true(any(grepl("theme: theme/uio-distill.css", yml, fixed = TRUE)))
    expect_true(any(grepl('output_dir: "_site"', yml, fixed = TRUE)))
  })

  it("points output_dir at docs/ for GitHub Pages", {
    site <- withr::local_tempdir()

    uio_distill_retheme(site, "GH Site", gh_pages = TRUE)

    yml <- readLines(file.path(site, "_site.yml"))
    expect_true(any(grepl('output_dir: "docs"', yml, fixed = TRUE)))
  })
})
