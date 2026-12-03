# Cocycles Homebrew tap

Homebrew formulae for [bitx](https://github.com/Cocycles/bitx), Bit's native CLI.

```sh
brew install cocycles/tap/bitx
bitx --version
```

Upgrade with `brew upgrade bitx`, remove with `brew uninstall bitx`.

The formula installs the prebuilt binary from bitx's GitHub release for macOS (Apple silicon, Intel) or Linux (arm64,
x64). Each archive's sha256 is pinned in the formula. Nothing else is installed, and the binary doesn't need Node.js to
run. bitx installed from npm (`@cocycles/bitx`) or by the installer (`~/.bitx/bin`) is a separate copy, and whichever
comes first on `PATH` runs. `bitx version --verbose` shows which copy is running.

## How the formula is updated

Don't edit `Formula/bitx.rb` by hand. After each release, the `homebrew-tap` job in bitx's release workflow
(`.github/workflows/release-npm.yml` in Cocycles/bitx) renders it from the release's `SHA256SUMS` with
`scripts/homebrew-formula.sh` and pushes it here. That job needs the `HOMEBREW_TAP_TOKEN` secret in Cocycles/bitx: a
fine-grained token with Contents read and write access to this repository only. Without the secret, the job is
skipped and the release still succeeds. Releases on npm's `next` tag aren't added here.

To render the formula by hand for a published release:

```sh
gh release download v<version> -R Cocycles/bitx -p SHA256SUMS
scripts/homebrew-formula.sh <version> SHA256SUMS > Formula/bitx.rb   # run from a clone of Cocycles/bitx
```
