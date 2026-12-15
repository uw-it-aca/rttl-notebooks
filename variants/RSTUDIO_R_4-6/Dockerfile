FROM us-west1-docker.pkg.dev/uwit-mci-axdd/rttl-images/jupyter-rstudio-notebook:2.9.1 AS stage1

LABEL maintainer="UWIT Teaching & Learning Systems <aca-it@uw.edu>"

USER $NB_UID

# Copy Dockerfile and Makefile into the container for reference
COPY --chown=$NB_UID:$NB_GID Dockerfile Makefile README.md /home/jovyan/

# Update conda-managed R (/opt/conda/lib/R) to 4.6.2. RStudio uses the R on PATH
# (/opt/conda/bin/R), so it picks this up with no further configuration.
# The solver removes r-* packages that have no 4.6 build; they are restored below.
RUN mamba install --yes --channel conda-forge 'r-base=4.6.2' && \
    mamba clean --all -f -y && \
    fix-permissions "${CONDA_DIR}" && \
    fix-permissions "/home/${NB_USER}"

# conda dropped r-* packages that have no 4.6 build (e.g. httr, terra, sf).
# Reinstall everything in installed_R_packages.txt that is now missing, plus
# rebuild anything still built for an older R. Spatial packages (sf, terra)
# compile against conda's GDAL/GEOS/PROJ/udunits. The ENV vars are kept at
# runtime so sf/terra can find the conda PROJ and GDAL data.
ENV PKG_CONFIG_PATH="${CONDA_DIR}/lib/pkgconfig:${CONDA_DIR}/share/pkgconfig" \
    PROJ_LIB="${CONDA_DIR}/share/proj" \
    GDAL_DATA="${CONDA_DIR}/share/gdal"
RUN mamba install --yes --channel conda-forge \
      gdal geos proj udunits2 sqlite libcurl curl libtiff pkg-config openssl \
      freetype fontconfig harfbuzz fribidi libpng libjpeg-turbo libwebp && \
    mamba clean --all -f -y

COPY --chown=$NB_UID:$NB_GID installed_R_packages.txt restore_r_packages.R Makevars.build /tmp/

# Output goes to a file: the full compile log exceeds BuildKit's log limit and
# hides the real error. On failure, show only error lines and the tail.
# R ignores CPPFLAGS from the environment; extra include dirs go in a Makevars.
RUN { R_MAKEVARS_USER=/tmp/Makevars.build Rscript /tmp/restore_r_packages.R /tmp/installed_R_packages.txt > /tmp/restore.log 2>&1 || \
      { echo "=== ERROR LINES ==="; \
        grep -nE "ERROR|error:|Error|fatal|not found|cannot find|undefined reference|Killed|cc1plus" /tmp/restore.log | grep -v "x86_64-conda-linux-gnu\|Warning" | tail -60; \
        echo "=== LOG TAIL ==="; tail -80 /tmp/restore.log; exit 1; }; } && \
    tail -5 /tmp/restore.log && \
    rm /tmp/Makevars.build /tmp/installed_R_packages.txt /tmp/restore_r_packages.R /tmp/restore.log && \
    fix-permissions "${CONDA_DIR}"

# Disable JupyterLab A11y checker, but leave installed
RUN jupyter labextension disable jupyterlab-a11y-checker
