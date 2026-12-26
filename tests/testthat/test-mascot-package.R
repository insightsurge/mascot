describe("the mascot package", {
  it("names Harsh Verma as author, maintainer and copyright holder", {
    # Given the installed package's metadata
    authors <- eval(parse(
      text = utils::packageDescription("mascot")[["Authors@R"]]
    ))

    # When we look for Harsh Verma
    harsh <- authors[authors$given == "Harsh" & authors$family == "Verma"]

    # Then there is exactly one entry, with all three roles
    expect_length(harsh, 1)
    expect_setequal(harsh$role, c("aut", "cre", "cph"))
    expect_identical(harsh$email, "analyticswithharsh@gmail.com")
  })

  it("is MIT licensed", {
    # Given / When
    licence <- utils::packageDescription("mascot")[["License"]]

    # Then
    expect_identical(licence, "MIT + file LICENSE")
  })

  it("carries a release version (x.y.z) or a development version (x.y.z.9000, .9001, ...)", {
    # Given / When
    version <- as.character(utils::packageVersion("mascot"))

    # Then
    expect_match(version, "^[0-9]+\\.[0-9]+\\.[0-9]+(\\.9[0-9]{3})?$")
  })
})

describe("mascot exports", {
  it("avoids names exported by base packages, shiny and htmltools", {
    exports <- getNamespaceExports("mascot")
    for (package in c("base", "stats", "utils", "graphics", "grDevices", "methods", "shiny", "htmltools")) {
      expect_equal(length(intersect(exports, getNamespaceExports(package))), 0, info = package)
    }
    expect_setequal(
      exports,
      c(
        "mascot",
        "update_mascot",
        "mascot_preview",
        "mascot_examples",
        "mascot_example",
        "mascot_studio",
        "mascot_character",
        "mascot_read_character",
        "mascot_check_character",
        "mascot_mood",
        "mascot_status",
        "mascot_size",
        "mascot_placement",
        "mascot_theme",
        "mascot_motion_settings",
        "mascot_popup_menu",
        "mascot_action",
        "mascot_colour_roles",
        "mascot_moods",
        "mascot_bubble",
        "mascot_gesture",
        "mascot_gestures",
        "mascot_characters",
        "mascot_families",
        "mascot_anchors",
        "mascot_palettes"
      )
    )
    expect_true(all(startsWith(setdiff(exports, c("mascot", "update_mascot")), "mascot_")))
  })
})
describe("condition reference", {
  it("documents every condition callers can handle", {
    root <- test_path("..", "..")
    db <- if (dir.exists(file.path(root, "man"))) tools::Rd_db(dir = root) else tools::Rd_db("mascot")
    text <- paste(capture.output(tools::Rd2txt(db[["mascot-package.Rd"]])), collapse = "\n")
    for (class in c(
      "mascot_error",
      "mascot_warning",
      "mascot_message",
      "mascot_error_choice",
      "mascot_error_dots",
      "mascot_error_argument",
      "mascot_error_character",
      "mascot_error_file",
      "mascot_palette_dropped",
      "mascot_gesture_dropped",
      "mascot_template_evicted",
      "mascot_update_ignored",
      "mascot_contrast",
      "mascot_placement_ignored"
    )) {
      expect_match(text, class, fixed = TRUE)
    }
  })
})

describe("experimental help topic badges", {
  it("shows the experimental badge on each experimental help topic", {
    # Keep this list in step with "Experimental in 0.1.0" in docs/standards.md.
    topics <- c(
      "mascot_studio",
      "mascot_preview",
      "mascot_theme",
      "mascot_placement",
      "mascot_character",
      "mascot_characters",
      "mascot_read_character",
      "mascot_check_character",
      "mascot_character_format"
    )
    root <- test_path("..", "..")
    db <- if (dir.exists(file.path(root, "man"))) {
      tools::Rd_db(dir = root)
    } else {
      tools::Rd_db("mascot")
    }
    for (topic in topics) {
      rd <- db[[paste0(topic, ".Rd")]]
      expect_false(is.null(rd), info = topic)
      expect_match(paste(as.character(rd), collapse = "\n"), "text-bg-warning", fixed = TRUE, info = topic)
    }
  })
})

describe("development history and changelog rules", {
  it("keeps the current version section above the 0.1.0 archive in docs/development-history.md", {
    history <- test_path("..", "..", "docs", "development-history.md")
    desc <- test_path("..", "..", "DESCRIPTION")
    skip_if_not(file.exists(history) && file.exists(desc), "Source-only check of docs/development-history.md")
    lines <- readLines(history, encoding = "UTF-8")
    ver <- trimws(unname(read.dcf(desc, fields = "Version")[, "Version"]))
    heading <- if (grepl("^[0-9]+\\.[0-9]+\\.[0-9]+\\.[0-9]+$", ver)) {
      "^##+ mascot [(]development version[)]$"
    } else {
      paste0("^##+ mascot ", gsub(".", "[.]", ver, fixed = TRUE), "$")
    }
    section_idx <- grep(heading, lines)
    archive_idx <- grep("^##+ Development of 0[.]1[.]0 [(]archive[)]$", lines)
    expect_length(section_idx, 1L)
    expect_length(archive_idx, 1L)
    expect_lt(section_idx, archive_idx)
    intro <- paste(lines[seq_len(section_idx - 1L)], collapse = " ")
    expect_match(intro, "NEWS.md", fixed = TRUE)
    expect_match(intro, "development version", fixed = TRUE)
  })

  it("documents development-history entries and skip-release-notes in rules and CONTRIBUTING", {
    rules <- test_path("..", "..", ".claude", "rules", "description-news.md")
    contributing <- test_path("..", "..", ".github", "CONTRIBUTING.md")
    skip_if_not(file.exists(rules) && file.exists(contributing), "Source-only check of contributor rules")
    for (path in c(rules, contributing)) {
      text <- paste(readLines(path, encoding = "UTF-8"), collapse = "\n")
      expect_match(text, "docs/development-history.md", fixed = TRUE, info = path)
      expect_match(text, "NEWS.md", fixed = TRUE, info = path)
      expect_match(text, "skip-release-notes", fixed = TRUE, info = path)
    }
  })
})
