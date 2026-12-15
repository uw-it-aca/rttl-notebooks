# Jupyter Notebook server with RStudio and latest R installed

Default Jupyter/RStudio images have R 4.5.3 installed, but this one has been updated to 4.6.2.

R is upgraded via conda (`r-base=4.6.2`). Conda drops packages without a 4.6 build, so the Dockerfile reinstalls everything in `installed_R_packages.txt` from CRAN (`restore_r_packages.R`) and fails the build if any package can't load. `sf`/`terra` and other native packages compile against conda's libraries (see `Makevars.build`), so the build is slow (~25 min).

Note: 4.6 introduced some breaking changes, so review any R packages you install for compatibility.
