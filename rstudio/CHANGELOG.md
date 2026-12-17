# RTTL Jupyter RStudio notebook image
All notable changes to the RStudio Jupyter Notebook image will be documented here. 

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.10.0] - 2026-12-16

### Added
- `install.R` now fails the image build if any expected R package is missing or fails to load. Previously `install.packages()` only warned, so failed builds went unnoticed.

### Changed
- Updated base image to use tag `ac62373f9f60` to use the latest Ubuntu 24.04 LTS & Python 3.13 build.
- Reduced image size:
  - Removed `apt-get upgrade`; OS updates now come from bumping the base image.
  - apt packages installed with `--no-install-recommends`; dropped `zip` (already in the base image).
  - RStudio Server `.deb` installed with `apt-get` instead of gdebi; removed `gdebi-core`.
  - R's temp files and pak's download cache are removed after `install.R` runs.
  - Moved flake8 from pip to conda.

### Removed
- Node.js and the `jupyter lab build` step (JupyterLab 4 extensions are prebuilt).
- `sf` and `terra` from `install.R`: their CRAN source builds were failing and the conda-forge versions (`r-sf`, `r-terra`) were being used instead.
- `maptools` from `install.R`: archived on CRAN in 2023 and was not being installed.

## [2.9.1] - 2026-09-10

### Changed
- Updated base image to use tag `hub-5.5.1` to match Hub version.
- Updated RStudio Server Version to v2026.08.2+200

## [2.9.0] - 2026-06-01

### Added
- Micromamba package manager.

### Changed
- Updated base image to use tag `hub-5.4.6` to match Hub version.
- Updated RStudio Server to v2026.05.0+218

## [2.8.0] - 2025-10-13

### Added
- Added Jupyter accessibility checker extension, jupyterlab-a11y-checker
- Added wrapper for nbgitpuller to prevent pod spawn failures. If errors are encountered a document will be added in the user's home directory.
- Trivy vulnerability scanning and sarif upload in build pipelines.

### Changed
- Updated base image to use tag `hub-5.4.0` which includes:
  - Base OS to Ubuntu 24.04
  - Python 3.13.8
  - R 4.5.1
  - For more details, see: [Changelog](https://jupyter-docker-stacks.readthedocs.io/en/latest/using/changelog.html) for Docker Stacks.
- Updated RStudio to v2025.09.1+401
- NumPy is updated to 2.3.3 as versions lower than v2 are no longer supported with Python 3.13+. (Note: NumPy 2 contained breaking changes from v1.x, so some packages may encounter compatibility issues)

## [2.7.1] - 2025-02-18

### Changed
- Pinned NumPy to < 2 due to dependency conflicts with newer verions
- Unpinned Plotly
- Moved to using dependency tree output for README

## [2.7.0] - 2024-11-24

### Fixed
- RStudio help pane links bug (see: https://github.com/jupyterhub/jupyter-rsession-proxy/issues/156)

### Changed
- Revert to jupyter/docker-stacks base images.
- Version jump to align all RTTL image versions.
- Moved package lists to separate files.

### Updated
- Changed upstream base notebook to quay.io/jupyter/r-notebook:hub-4.1.5. See [build manifest](https://github.com/jupyter/docker-stacks/wiki/x86_64-default-r-notebook-996fae1248fc). 
- JupyterLab v4.2.0
- Jupyter Notebook v7.2.0
- Python v3.11.9
- R v4.3.3
- RStudio v2023.12.1 Build 402

## [2.6.1-B] - 2024-02-12

### Updated
- Updated to latest version of RStudio Server [rstudio-server-2023.12.1-402](https://posit.co/download/rstudio-server/)

## Fixed
- Fixed download and R package install issues in the RStudio console.

## [2.5.0-B] - 2024-01-11

### Fixed
- An issue with image streaming from Artifact Registry required switching to rebuilt [jupyter-docker-stacks](https://jupyter-docker-stacks.readthedocs.io/en/latest/index.html) images without any WORKDIR statements (which can cause duplicate layers to be created).

## [2.5.0] - 2023-06-05

### Changed
- Changed upstream base notebook to jupyter/r-notebook:hub-3.1.1, which is based on Ubuntu 22.04 and includes many package updates.
- Updated RStudio server to rstudio-server-2023.03.0-386-amd64
- Updated R to version 4.2.3 (2023-03-15)

## [2.4.6] - 2023-03-24

### Added
- R packages: statnet, igraph

### Changed
- Using suid-wrapper to set sticky bit on RStudio binary is no longer needed (or supported) in image streaming on GKE 1.24+

## [2.4.1] - 2022-09-20

### Added
- R packages: mosaic, lubridate, janitor, scales, infer, skimr

## [2.4.0] - 2022-09-15

### Added
- Updated RStudio Server to v2022.07.1+554, which includes support for Quarto documents.

## [2.3.5] - 2022-05-17

### Added
- Added CMake util and nloptr package for RStudio

## [2.3.4] - 2022-04-08

### Fixed
- Bug with tidyverse package and timedatectl in containers. See: https://skeptric.com/tidyverse-timedatectl-wsl2/

## [2.3.3] - 2022-03-14

### Added
- Added Keras & TensorFlow packages for RStudio

### Updated
- Updated RStudio server version: 2022.02.0-443-amd64

## [2.3.2] - 2022-02-18

### Added
- Added R packages: gstat, spatial, spdep, spatialreg

## [2.3.1] - 2022-02-04

### Fixed
- Fixed RStudio startup issue when container image is streamed

## [2.3] - 2022-02-03

### Added
- Added R package: fastr2

### Changed
- ~~Version major.minor numbering now tracks with rttl-admin tool~~
- Moved images to Google Artifact Registry

### Fixed
- Issue that prevented R builtin help from rendering

## [1.4.2] - 2021-12-23

### Changed
- Increased version for upstream base notebook: jupyter/r-notebook:hub-1.4.2
- Supports JupyterHub v1.4.2
- Update to JupyterLab v3.2.2
- Update RStudio Server version 2021.09.1 Build 372 
- Update R to v4.1.1

### Fixed
- Fixed issue with repr package leading to broken help output
- Fixed issue preventing nbgitpuller from working
