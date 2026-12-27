# Homebrew tap for Coding Agent Inspector

[Coding Agent Inspector](https://github.com/ionionascu/coding-agent-inspector) shows what Claude Code and Codex do: model calls, tools, subagents, tokens and cost, live and on your computer.

On a Mac with an Apple chip, or on Linux:

```sh
brew install ionionascu/tap/coding-agent-inspector
```

Then, in your project:

```sh
coding-agent-inspector claude      # or: codex
```

To update, stop the inspector first:

```sh
coding-agent-inspector stop
brew upgrade coding-agent-inspector
```

The formula installs `coding-agent-inspector` and `session-compare` from the project's [published releases](https://github.com/ionionascu/coding-agent-inspector/releases) and checks their SHA-256 checksums. It is written by a [script](https://github.com/ionionascu/coding-agent-inspector/blob/main/.github/release/homebrew.py) for each release, so please don't edit it here.

Report problems in the [main repository](https://github.com/ionionascu/coding-agent-inspector/issues), and vulnerabilities through its [security policy](https://github.com/ionionascu/coding-agent-inspector/blob/main/SECURITY.md). More on installing: [Install](https://github.com/ionionascu/coding-agent-inspector/blob/main/docs/install.md).
