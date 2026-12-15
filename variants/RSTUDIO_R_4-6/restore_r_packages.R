args <- commandArgs(trailingOnly = TRUE)
repos <- "https://cloud.r-project.org"
options(repos = repos, Ncpus = 4)

lines <- readLines(args[1])
wanted <- unique(sub('^(\\S+)\\s+".*$', "\\1", grep('^\\S+\\s+"', lines, value = TRUE)))
wanted <- setdiff(wanted, "Package")

missing <- setdiff(wanted, rownames(installed.packages()))
cat("Missing packages:", missing, "\n")
if (length(missing)) install.packages(missing)

old <- old.packages(checkBuilt = TRUE)
if (!is.null(old)) install.packages(rownames(old))

# Retry failures serially (parallel installs interleave logs and can fail
# on make races); dependency order means failed deps get retried first.
for (i in 1:2) {
  todo <- setdiff(wanted, rownames(installed.packages()))
  if (!length(todo)) break
  cat("\n===== RETRY", i, "serial install of:", todo, "\n")
  Sys.setenv(MAKEFLAGS = "-j1")
  install.packages(todo, Ncpus = 1)
}

# Fail the build if anything can't be loaded
bad <- Filter(function(p) !requireNamespace(p, quietly = TRUE), wanted)
if (length(bad)) stop("Packages failed to load: ", paste(bad, collapse = ", "))
cat(R.version.string, "\n")
