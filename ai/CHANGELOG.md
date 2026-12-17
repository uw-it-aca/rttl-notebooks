# RTTL Jupyter AI notebook image
All notable changes to the AI Jupyter Notebook image will be documented here. 

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.10.0] - 2026-12-17

### Added
- [Claude Code](https://code.claude.com/docs/en/overview) CLI (pinned stable release, checksum verified) and the [claude-agent-acp](https://github.com/agentclientprotocol/claude-agent-acp) adapter for the Claude persona in the JupyterLab chat. Both are installed from standalone binaries, so Node.js isn't needed.
- Jupyternaut chat assistant (`jupyter-ai[jupyternaut]`) and `%%ai` notebook magics (`jupyter-ai[magics]`).

### Changed
- See RStudio CHANGELOG.
- GitHub Copilot CLI is now installed from its standalone release binary (pinned version, checksum verified) instead of npm, as Node.js was removed from the RStudio base image.
- `pip install jupyter-ai[all]` replaced with `pip install jupyter-ai[jupyternaut,magics]`. jupyter-ai 3.x has no `[all]` extra, so previously only the core package was installed. The pip cache is no longer kept in the image.

## [2.9.1] - 2026-09-10

### Added
- GitHub Copilot CLI (https://docs.github.com/en/copilot/how-tos/copilot-cli/set-up-copilot-cli/install-copilot-cli)

### Changed
- See RStudio CHANGELOG.

## [2.9.0] - 2026-06-01

See RStudio CHANGELOG.

## [2.8.0] - 2025-10-13

See RStudio CHANGELOG.

## [2.7.0] - 2025-09-05

Initial release of AI image. Added [jupyter-ai](https://github.com/jupyterlab/jupyter-ai) packages and enabled copilot integration in RStudio.
