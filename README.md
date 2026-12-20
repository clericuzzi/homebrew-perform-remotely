# perform-remotely Homebrew tap

The worker for perform-remotely, packaged for Homebrew. This repository holds only the formula; the
binaries are attached to its [releases](../../releases). The source lives elsewhere.

## Install

```sh
brew install clericuzzi/perform-remotely/perform-remotely
```

It needs macOS for now, because it keeps its secrets in the Keychain.

## Use

Connect your accounts to a space in the app first. Then, on your computer:

```sh
perform-remotely connect jira   # asks for your Jira's address and a token
perform-remotely login          # links this computer to your account
perform-remotely run            # sends what changes every 5 minutes, until Ctrl+C
```

For GitHub accounts, sign in with `gh auth login` first. `perform-remotely status` says what's connected,
`perform-remotely sync --dry-run` shows what would be sent, and `perform-remotely help` lists every
command.

Your tokens stay on your computer, in the macOS Keychain.

## Update

```sh
brew update && brew upgrade perform-remotely
```

## Uninstall

```sh
perform-remotely disconnect jira
perform-remotely logout
brew uninstall perform-remotely
```

## Coming from a version before 1.0.0

1.0.0 is a new program. If an older one is still installed, remove it first, with its background service and
data: `perform-remotely cleanup`, then `brew uninstall perform-remotely`.
