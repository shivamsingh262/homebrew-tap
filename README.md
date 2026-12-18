# homebrew-tap

Homebrew tap for shivamsingh262's tools. tailyard works on macOS and Linux; Claude Buddy is macOS only.

## Install

```sh
brew install shivamsingh262/tap/tailyard
brew install --cask shivamsingh262/tap/claude-buddy
```

Or tap once, then install by name:

```sh
brew tap shivamsingh262/tap
brew install tailyard
```

## Available tools

| Name | Type | Description |
| --- | --- | --- |
| [tailyard](https://github.com/shivamsingh262/tailyard) | cask | One terminal for your local dev stack: logs, HTTP traffic, browser console and Redis queues |
| [claude-buddy](https://github.com/shivamsingh262/claude-buddy) | cask | A desktop character that shows what your Claude Code sessions are doing (macOS 14+) |

tailyard's cask is updated automatically by its release workflow, so
`brew upgrade` picks up new versions. Claude Buddy's cask is updated by hand
from each release run's summary.
