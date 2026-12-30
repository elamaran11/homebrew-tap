# Homebrew tap for elamaran11

This repository tells [Homebrew](https://brew.sh) how to install the tools below. The tools themselves live in their own repositories.

| Tool | What it does | Install |
|---|---|---|
| [git-undone](https://github.com/elamaran11/git-undone) | Lists the lines a Git branch added and later took back out | `brew install elamaran11/tap/git-undone` |

## Install

```bash
brew install elamaran11/tap/git-undone
```

Then run it inside a Git repository, on the branch you want to check:

```bash
git undone --base main
```

The [git-undone README](https://github.com/elamaran11/git-undone#readme) covers the options, a pre-push hook and a GitHub Actions workflow.

In a `Brewfile`:

```ruby
tap "elamaran11/tap"
brew "elamaran11/tap/git-undone"
```

## Update or remove

```bash
brew update && brew upgrade git-undone
brew uninstall git-undone
```

## If Homebrew says the tap is not trusted

Homebrew asks you to trust formulas from outside its official catalog. To trust only this one:

```bash
brew trust --formula elamaran11/tap/git-undone
```

## Problems

- The tool gives a wrong result or an error: [open an issue in git-undone](https://github.com/elamaran11/git-undone/issues).
- The install fails: [open an issue here](https://github.com/elamaran11/homebrew-tap/issues), with the output of `brew config`.

Each formula records the SHA-256 checksum of its release file. Homebrew stops the install if the download does not match.
