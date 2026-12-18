# homebrew-tap

Homebrew tap for shivamsingh262's tools. tailyard works on macOS and Linux; Claude Buddy is macOS only.

## Install

```sh
brew tap shivamsingh262/tap
brew trust shivamsingh262/tap   # Homebrew 7 and later only load casks from trusted taps
brew install tailyard
brew install --cask claude-buddy
```

## Available tools

| Name | Type | Description |
| --- | --- | --- |
| [tailyard](https://github.com/shivamsingh262/tailyard) | cask | One terminal for your local dev stack: logs, HTTP traffic, browser console and Redis queues |
| [claude-buddy](https://github.com/shivamsingh262/claude-buddy) | cask | A desktop character that shows what your Claude Code sessions are doing (macOS 14+) |

tailyard's cask is updated automatically by its release workflow, so
`brew upgrade` picks up new versions. Claude Buddy's cask is updated by hand
from each release run's summary.
