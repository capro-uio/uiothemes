describe("uio_distill_scaffold()", {
  it("writes the themed templates and output_dir for a plain site", {
    dir <- withr::local_tempdir()
    site <- file.path(dir, "mysite")

    uio_distill_scaffold(site, "My Site")

    expect_true(all(file.exists(file.path(
      site, c("_site.yml", "index.Rmd", "about.Rmd")
    ))))
    expect_true(file.exists(file.path(site, "theme", "uio-distill.css")))
    yml <- readLines(file.path(site, "_site.yml"))
    expect_true(any(grepl('title: "My Site"', yml, fixed = TRUE)))
    expect_true(any(grepl('output_dir: "_site"', yml, fixed = TRUE)))
    expect_false(file.exists(file.path(site, ".nojekyll")))
  })

  it("switches to docs/ and adds .nojekyll for GitHub Pages", {
    dir <- withr::local_tempdir()
    site <- file.path(dir, "ghsite")

    uio_distill_scaffold(site, "GH Site", gh_pages = TRUE)

    yml <- readLines(file.path(site, "_site.yml"))
    expect_true(any(grepl('output_dir: "docs"', yml, fixed = TRUE)))
    expect_true(file.exists(file.path(site, ".nojekyll")))
  })
})
