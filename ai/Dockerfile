FROM us-west1-docker.pkg.dev/uwit-mci-axdd/rttl-images/jupyter-rstudio-notebook:2.10.0

LABEL maintainer="UWIT Student & Educational Technology Services <aca-it@uw.edu>"

USER root

# RStudio's Copilot integration uses the Node.js and copilot-language-server bundled with RStudio Server.
RUN echo 'copilot-enabled=1' >> /etc/rstudio/rsession.conf

# GitHub Copilot CLI, used by the jupyter-ai Copilot persona (`copilot --acp --stdio`) and from the terminal.
# Installed from the standalone release binary, so Node.js/npm aren't needed. This does what
# https://gh.io/copilot-install does when run as root, with a pinned version and checksum.
# To update: pick a release from https://github.com/github/copilot-cli/releases and take the
# copilot-linux-x64.tar.gz line from its SHA256SUMS.txt.
ARG COPILOT_CLI_VERSION=v1.0.128
ARG COPILOT_CLI_SHA256=9447e637f62009e9147de6708f147a90104d61bbc1fc8a1ace9de5bea32922db
RUN curl -fsSL -o /tmp/copilot.tar.gz \
        "https://github.com/github/copilot-cli/releases/download/${COPILOT_CLI_VERSION}/copilot-linux-x64.tar.gz" \
    && echo "${COPILOT_CLI_SHA256}  /tmp/copilot.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/copilot.tar.gz -C /usr/local/bin copilot \
    && chmod 755 /usr/local/bin/copilot \
    && rm /tmp/copilot.tar.gz

# Claude Code CLI, installed system-wide from the native release binary. The official installer
# (https://claude.ai/install.sh) installs per-user under ~/.local, which the hub's home volume would hide.
# This does the same download and manifest checksum check, pinned to a version from the stable channel.
# To update: VERSION from https://downloads.claude.ai/claude-code-releases/stable, then the
# platforms."linux-x64".checksum value from https://downloads.claude.ai/claude-code-releases/<VERSION>/manifest.json
ARG CLAUDE_CODE_VERSION=2.1.345
ARG CLAUDE_CODE_SHA256=ae700e8ead0ca546017716bb07d708b13647de63e0cb9218eed14f3ec59139d6
RUN curl -fsSL -o /usr/local/bin/claude \
        "https://downloads.claude.ai/claude-code-releases/${CLAUDE_CODE_VERSION}/linux-x64/claude" \
    && echo "${CLAUDE_CODE_SHA256}  /usr/local/bin/claude" | sha256sum -c - \
    && chmod 755 /usr/local/bin/claude
# The binary in /usr/local/bin isn't writable by users, so turn off its self-updater.
ENV DISABLE_AUTOUPDATER=1

# ACP adapter that jupyter-ai's Claude persona runs (`claude-agent-acp`). Installed from its standalone
# release instead of npm, so Node.js isn't needed. The release bundles its own `claude` binary next to the
# adapter, so it's kept together in its own directory and only the adapter is linked onto the PATH.
# To update: pick a release from https://github.com/agentclientprotocol/claude-agent-acp/releases and take
# the sha256 digest shown for claude-agent-acp-linux-x64.tar.gz.
ARG CLAUDE_AGENT_ACP_VERSION=v0.118.1
ARG CLAUDE_AGENT_ACP_SHA256=803c87cf98d0b4e2b2ac14bf7d29b8c95618df77f6be6bf6b6d1170ec6b568d3
RUN curl -fsSL -o /tmp/claude-agent-acp.tar.gz \
        "https://github.com/agentclientprotocol/claude-agent-acp/releases/download/${CLAUDE_AGENT_ACP_VERSION}/claude-agent-acp-linux-x64.tar.gz" \
    && echo "${CLAUDE_AGENT_ACP_SHA256}  /tmp/claude-agent-acp.tar.gz" | sha256sum -c - \
    && mkdir -p /opt/claude-agent-acp \
    && tar -xzf /tmp/claude-agent-acp.tar.gz --no-same-owner -C /opt/claude-agent-acp \
    && chmod 755 /opt/claude-agent-acp/* \
    && ln -s /opt/claude-agent-acp/claude-agent-acp /usr/local/bin/claude-agent-acp \
    && rm /tmp/claude-agent-acp.tar.gz

USER $NB_UID

# jupyter-ai 3.x has no [all] extra (pip only warns and installs the core package).
# jupyternaut: built-in chat assistant (litellm; users supply their own API keys). magics: %%ai notebook magics.
RUN pip install --no-cache-dir "jupyter-ai[jupyternaut,magics]"
