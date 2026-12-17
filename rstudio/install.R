cran_us <- c('IRkernel', 'epiR', 'fastR2', 'fivethirtyeight', 'janitor', 'lubridate', 'mosaic', 'openintro', 'patchwork', 'scales', 'skimr', 'tidyverse')
# sf and terra come from conda (r-sf via r-spdep, r-terra); maptools was archived on CRAN in 2023.
cran_rstudio <- c('plotly', 'here', 'tabula', 'ggbeeswarm', 'cowplot', 'ggtext', 'raster', 'spatstat', 'RColorBrewer', 'viridis', 'wesanderson', 'rcarbon', 'ggridges', 'ggrepel', 'visdat', 'igraph', 'statnet', 'gapminder')
drat <- c('fivethirtyeightdata')
github <- c(dsbox = 'rstudio-education/dsbox', gradethis = 'rstudio/gradethis')
from_conda <- c('sf', 'terra')

install.packages(cran_us, repos='http://cran.us.r-project.org')
install.packages(cran_rstudio, repos='https://cran.rstudio.com')
install.packages(drat, repos='https://fivethirtyeightdata.github.io/drat/', type='source')
for (repo in github) pak::pak(repo)
IRkernel::installspec()

# install.packages() only warns when a package fails to build, so check that every
# expected package loads and fail the image build if any don't.
expected <- c(cran_us, cran_rstudio, drat, names(github), from_conda)
failed <- expected[!vapply(expected, requireNamespace, logical(1), quietly = TRUE)]
if (length(failed) > 0) {
    stop('R packages missing or failing to load: ', paste(failed, collapse = ', '))
}
cat('All', length(expected), 'expected R packages load.\n')
