ARG BASE_CONTAINER=quay.io/jupyter/scipy-notebook:ac62373f9f60
# Based on docker-stacks images at https://github.com/jupyter/docker-stacks/blob/main/images/scipy-notebook/Dockerfile
# Ubuntu 24.04 LTS (noble)

FROM $BASE_CONTAINER

LABEL maintainer="UWIT Student & Educational Technology Services <aca-it@uw.edu>"

USER root

# Needed for libncurses5 package - TODO review if this is still needed vs Ubuntu 24 native libncurses6
RUN echo "deb http://security.ubuntu.com/ubuntu focal-security main universe" > /etc/apt/sources.list.d/ubuntu-focal-sources.list

# Copy apt packages list
COPY --chown=$NB_UID:$NB_GID apt.txt /home/jovyan/

# No `apt-get upgrade`: upgraded files would be stored twice (base layer + this layer).
# Pick up OS security fixes by bumping BASE_CONTAINER instead.
RUN apt-get update --fix-missing > /dev/null && apt-get remove --yes ffmpeg \
        && if test -f "/home/jovyan/apt.txt" ; then \
            xargs -a /home/jovyan/apt.txt apt-get install --yes --no-install-recommends; \
        fi \
        && apt-get clean > /dev/null \
        && rm -rf /var/lib/apt/lists/*

# Install micromamba
RUN curl -fsSL https://micro.mamba.pm/api/micromamba/linux-64/latest \
    | bzip2 -d | tar x --to-stdout bin/micromamba > /usr/local/bin/micromamba \
    && chmod +x /usr/local/bin/micromamba

ENV MAMBA_ROOT_PREFIX=/opt/conda

# Add wrapper for gitpuller
COPY --chmod=755 safe_gitpuller.sh /usr/local/bin/safe_gitpuller

USER $NB_UID

# Install Conda packages. Solves run one after another to limit solver memory,
# but in a single layer so packages updated by a later solve aren't stored twice.
# Octave comes from conda-forge for a newer version than Ubuntu apt provides.
COPY --chown=$NB_UID:$NB_GID conda-packages.txt conda-packages-light.txt /home/jovyan/
RUN set -ex \
    && micromamba install --quiet --yes --freeze-installed --file /home/jovyan/conda-packages.txt \
    && micromamba clean --all -f -y \
    && micromamba install --quiet --yes --freeze-installed --file /home/jovyan/conda-packages-light.txt \
    && micromamba clean --all -f -y \
    && micromamba install --quiet --yes octave \
    && micromamba clean --all -f -y \
    && jupyter labextension disable "@jupyterlab/apputils-extension:announcements" \
    && fix-permissions "${CONDA_DIR}" \
    && fix-permissions "/home/${NB_USER}"

# Install Python packages
COPY --chown=$NB_UID:$NB_GID pip-packages.txt /home/jovyan/
RUN pip install -r pip-packages.txt \
  && jupyter server extension enable nbgitpuller --sys-prefix \
  && pip cache purge

# Install Python packages from Torch indexes
COPY --chown=$NB_UID:$NB_GID pip-torch-packages.txt /home/jovyan/
RUN pip install -r pip-torch-packages.txt && pip cache purge

# Disable JupyterLab A11y checker, but leave installed
RUN jupyter labextension disable jupyterlab-a11y-checker

# Fix LD_LIBRARY_PATH
RUN conda env config vars set LD_LIBRARY_PATH=$LD_LIBRARY_PATH:"$(python3-config --prefix)/lib"
