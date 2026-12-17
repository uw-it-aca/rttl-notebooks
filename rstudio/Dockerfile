ARG BASE_CONTAINER=quay.io/jupyter/r-notebook:ac62373f9f60
# Based on docker-stacks images at https://github.com/jupyter/docker-stacks/blob/main/images/r-notebook/Dockerfile
# Ubuntu 24.04 LTS (noble)

FROM $BASE_CONTAINER

LABEL maintainer="UWIT Student & Educational Technology Services <aca-it@uw.edu>"

USER root

# Copy apt packages list
COPY --chown=$NB_UID:$NB_GID apt.txt /home/jovyan/

# Per: https://posit.co/download/rstudio-server/
# No `apt-get upgrade`: upgraded files would be stored twice (base layer + this layer).
# Pick up OS security fixes by bumping BASE_CONTAINER instead.
# apt-get resolves the RStudio .deb's dependencies itself, so gdebi isn't needed.
RUN apt-get update --fix-missing > /dev/null && apt-get remove --yes ffmpeg && \
    xargs -a /home/jovyan/apt.txt apt-get install --yes --no-install-recommends && \
    curl --silent -L --fail https://download2.rstudio.org/server/jammy/amd64/rstudio-server-2026.12.0-298-amd64.deb > /tmp/rstudio.deb && \
    echo 'b472d8edb2ae04f33cb2292e3201523cc5297f9db8f1e33667c8fb51061423cd  /tmp/rstudio.deb' | shasum -a 256 -c - && \
    apt-get install --yes --no-install-recommends /tmp/rstudio.deb && \
    rm /tmp/rstudio.deb && \
    apt-get clean > /dev/null && \
    rm -rf /var/lib/apt/lists/*

# Fix for error: "System has not been booted with systemd as init system (PID 1)" related to timedatectl running in containers.
RUN echo 'TZ="America/Los_Angeles"' >> /opt/conda/lib/R/etc/Renviron

# Fix for PROJ path errors; grant jovyan ownership of rstudio config
RUN echo "rsession-ld-library-path=/opt/conda/lib" >> /etc/rstudio/rserver.conf \
    && echo "server-user=jovyan" >> /etc/rstudio/rserver.conf \
    && chown -R $NB_UID:$NB_GID /etc/rstudio /var/lib/rstudio-server /var/run/rstudio-server /var/log/rstudio
ENV PATH=$PATH:/usr/lib/rstudio-server/bin

# Install micromamba
RUN curl -fsSL https://micro.mamba.pm/api/micromamba/linux-64/latest \
    | bzip2 -d | tar x --to-stdout bin/micromamba > /usr/local/bin/micromamba \
    && chmod +x /usr/local/bin/micromamba

ENV MAMBA_ROOT_PREFIX=/opt/conda

# Add wrapper for gitpuller
COPY --chmod=755 safe_gitpuller.sh /usr/local/bin/safe_gitpuller

USER $NB_UID

RUN echo "PROJ_LIB=/opt/conda/share/proj" >> /opt/conda/lib/R/etc/Renviron.site

# Install Conda packages
COPY --chown=$NB_UID:$NB_GID conda-packages.txt /home/jovyan/

RUN set -ex \
    && micromamba install --quiet --yes --freeze-installed --file /home/jovyan/conda-packages.txt \
    && micromamba clean --all -f -y \
    && jupyter labextension disable "@jupyterlab/apputils-extension:announcements" \
    && fix-permissions "${CONDA_DIR}" \
    && fix-permissions "/home/${NB_USER}"

# Install Pip packages
COPY --chown=$NB_UID:$NB_GID pip-packages.txt /home/jovyan/
RUN pip install -r pip-packages.txt \
  && jupyter server extension enable nbgitpuller --sys-prefix \
  && pip cache purge

# Install R packages
COPY --chown=$NB_UID:$NB_GID install.R /home/jovyan/
## Run an install.R script, if it exists. Remove R's temp dirs (only jovyan's; an earlier root step leaves an empty one) and pak's download cache in the same layer.
RUN if [ -f /home/jovyan/install.R ]; then R --quiet -f /home/jovyan/install.R; fi \
    && find /tmp -maxdepth 1 -name 'Rtmp*' -user "$NB_UID" -exec rm -rf {} + \
    && rm -rf /home/jovyan/.cache/R

# Disable JupyterLab A11y checker, but leave installed
RUN jupyter labextension disable jupyterlab-a11y-checker