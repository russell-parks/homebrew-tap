# Russell Parks' Homebrew tap

## Codex fork

Prebuilt macOS and Linux packages (arm64 and x86_64) of [russell-parks/codex](https://github.com/russell-parks/codex), including reusable named worktrees, external account recovery, the SQLite log-sink workaround, and local telemetry.

| Formula | Version |
| --- | --- |
| `codex@latest` | Latest verified `integration/latest` snapshot |
| `codex` | 0.174.0 (latest published fork) |
| `codex@0.174` | 0.174.0 |
| `codex@0.173` | 0.173.0 |
| `codex@0.172` | 0.172.0 |
| `codex@0.171` | 0.171.0 |
| `codex@0.170` | 0.170.0 |
| `codex@0.169` | 0.169.1 |
| `codex@0.168` | 0.168.0 |
| `codex@0.167` | 0.167.2 |
| `codex@0.166` | 0.166.0 |
| `codex@0.165` | 0.165.0 |
| `codex@0.163` | 0.163.0 |
| `codex@0.162` | 0.162.1 |

The default formula links the `codex` command and follows the newest published stable release of this fork. A newer OpenAI release alone does not change it. If the upstream cask owns the command, remove it with `brew uninstall --cask codex` before switching. Unlink any manually linked integration build with `brew unlink russell-parks/tap/codex@latest` and remove its PATH override when switching to stable.

Install the default fork build:

```sh
brew tap russell-parks/tap
brew install russell-parks/tap/codex
codex --version
```

For an existing installation, run `brew update` followed by `brew upgrade russell-parks/tap/codex`.

Install the integration channel:

```sh
brew install russell-parks/tap/codex@latest
export PATH="$(brew --prefix russell-parks/tap/codex@latest)/bin:$PATH"
codex --version
```

`codex@latest` is an alias for the `codex-latest` formula. It pins immutable fork packages built from one `integration/latest` commit. Its formula version records the build's UTC timestamp. The CLI reports its source version. GitHub Actions checks for a published snapshot twice an hour and promotes it only after all six native build checks and the four Homebrew platform installation tests pass. The promotion workflow can also be dispatched manually. The stable `codex` channel continues to follow tagged releases.

While a newer integration commit is building, the formula keeps the previous verified snapshot. Promotion resumes when the new snapshot has been published.

Add the `export PATH` line to your shell configuration to keep that selection.
The integration and minor-series formulae remain keg-only. The former `codex-fork` and `codex-fork@<major>.<minor>` names remain available as aliases.

Install and run a specific release:

```sh
brew install russell-parks/tap/codex@0.174
"$(brew --prefix russell-parks/tap/codex@0.174)/bin/codex" --version

brew install russell-parks/tap/codex@0.173
"$(brew --prefix russell-parks/tap/codex@0.173)/bin/codex" --version

brew install russell-parks/tap/codex@0.172
"$(brew --prefix russell-parks/tap/codex@0.172)/bin/codex" --version
```

The versioned formulae can coexist. Their runtime helpers and resources stay together under each formula's `libexec` directory. Each recipe pins a SHA-256 checksum of its fork release archive.

Formula installation and runtime checks run on native GitHub-hosted macOS and Linux runners using these prebuilt release archives. No local compilation is needed.

New releases support Apple Silicon and Intel Macs, plus Linux arm64 and x86_64. Older pinned formulas retain their original platform support. Release provenance and checksums accompany the assets in the fork repository's GitHub releases.

## Documentation

See `brew help`, `man brew`, or [Homebrew's documentation](https://docs.brew.sh).
