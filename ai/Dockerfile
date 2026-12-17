FROM us-west1-docker.pkg.dev/uwit-mci-axdd/rttl-images/jupyter-rstudio-notebook:2.10.0 AS stage1

LABEL maintainer="UWIT Teaching & Learning Systems <aca-it@uw.edu>"

USER root

RUN echo 'copilot-enabled=1' >> /etc/rstudio/rsession.conf

# TODO: install copilot cli without npm?
RUN npm install -g @github/copilot

# TODO: install Claude cli for users who want to use Claude.

USER $NB_UID

RUN pip install jupyter-ai[all]