# RTTL Jupyter R notebook image
All notable changes to the R Jupyter Notebook image will be documented here. 

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.10.0] - 2026-12-16

### Changed
- Updated base image to use tag `ac62373f9f60` to use the latest Ubuntu 24.04 LTS & Python 3.13 build.
- Reduced image size:
  - Removed `apt-get upgrade`; OS updates now come from bumping the base image.
  - apt packages installed with `--no-install-recommends`; dropped packages already in the base image (gcc, gfortran, openssh-client, texlive-*, unixodbc, zip).
  - Octave no longer pulls in its recommended GUI/Java packages (LibreOffice, OpenJDK, Qt gnuplot, systemd). `gnuplot-nox`, `fonts-freefont-otf` and `ghostscript` are installed explicitly so plotting and `print` to PNG/PDF/EPS keep working, and `libopenblas0` for fast BLAS.
  - Conda installs consolidated into a single layer (separate solves retained).
  - Moved flake8, fuzzywuzzy, joblib, tqdm, unidecode and scikit-learn from pip to conda.

### Removed
- Node.js and the `jupyter lab build` step (JupyterLab 4 extensions are prebuilt).

## [2.9.0] - 2026-06-01

### Added
- Micromamba package manager.

### Changed
- Updated base image to use tag `hub-5.4.6` to match Hub version.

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
- NumPy is updated to 2.3.3 as versions lower than v2 are no longer supported with Python 3.13+. (Note: NumPy 2 contained breaking changes from v1.x, so some packages may encounter compatibility issues)
- [blis](https://github.com/explosion/cython-blis) unpinned from 1.2.0
- [thinc](https://github.com/explosion/thinc) unpinned from 8.3.4
- [biogeme](https://biogeme.epfl.ch) unpinned from <3.2.14

### Removed
- [gensim](https://anaconda.org/conda-forge/gensim) is not compatible with Python 3.13+ until v4.4+
  - [pyLDAvis](https://pyldavis.readthedocs.io/en/latest/readme.html) which depends on gensim
- [requests-html](https://github.com/kennethreitz/requests-html) has not been updated for years and requires a very old version of `urllib3` that conflicts with other packages.

## [2.7.1] - 2025-02-18

### Changed
- Pinned NumPy to < 2 due to dependency conflicts with newer verions
- Unpinned Plotly
- Moved to using dependency tree output for README

## [2.7.0] - 2024-11-24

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

## [2.4.0-B] - 2024-01-11

### Fixed
- An issue with image streaming from Artifact Registry required switching to rebuilt [jupyter-docker-stacks](https://jupyter-docker-stacks.readthedocs.io/en/latest/index.html) images without any WORKDIR statements (which can cause duplicate layers to be created).

## [2.4.0] - 2023-06-05

### Changed
- Changed upstream base notebook to jupyter/r-notebook:hub-3.1.1, which is based on Ubuntu 22.04 and includes many package updates.

## [2.3] - 2022-02-03

### Changed
- ~~Version major.minor numbering now tracks with rttl-admin tool~~
- Moved images to Google Artifact Registry

## [1.4.2] - 2021-12-23

### Changed
- Increased version for upstream base notebook: jupyter/r-notebook:hub-1.4.2
- Supports JupyterHub v1.4.2
- Update to JupyterLab v3.2.2
- Update R to v4.1.1

### Fixed
- Fixed issue with repr package leading to broken help output

## [1.3.0] - 2021-06.14

### Changed
- Increased version for upstream base notebook: jupyter/r-notebook:hub-1.3.0