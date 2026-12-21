# Tests

Automated tests for the Iranian Servers Toolkit, written with
[bats](https://github.com/bats-core/bats-core) (Bash Automated Testing System).

The suite sources `start.sh` and exercises the non-interactive functions
(`print_version`, `print_help`, `detect_distro`, `apply_dns`) and the
`--version` CLI path. Sourcing is side-effect-free, so no root is required and
no interactive menu opens.

## Run in CI

These tests run automatically on every push and pull request via the
`.github/workflows/ci.yml` workflow, alongside `shellcheck start.sh`.

## Run locally

Install bats, then run the suite from the repository root:

```bash
# Debian/Ubuntu
sudo apt-get install -y bats

# macOS (Homebrew)
brew install bats-core

# Run the suite
bats tests/
```
