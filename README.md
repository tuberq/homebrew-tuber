# homebrew-tuber

Homebrew tap for [Tuber](https://github.com/tuberq/tuber) — a fast work queue server (Rust rewrite of beanstalkd) and its companion tools.

## Formulae

| Formula | Description | Version | Source |
|---------|-------------|---------|--------|
| `tuber` | Work queue server | 0.27.0 | [tuberq/tuber](https://github.com/tuberq/tuber) |
| `tuber-tui` | Terminal UI for monitoring and managing queues | 0.26.0 | [tuberq/tuber-rs](https://github.com/tuberq/tuber-rs) |
| `tuber-cli` | CLI client for interacting with queues | 0.26.0 | [tuberq/tuber-rs](https://github.com/tuberq/tuber-rs) |

## Installation

```sh
brew tap tuberq/tuber
```

Install the server:

```sh
brew install tuber
```

Install the client tools:

```sh
brew install tuber-tui
brew install tuber-cli
```

## Supported platforms

- macOS (Apple Silicon & Intel)
- Linux (ARM & x86_64)

## Updating formulae

Regenerate formulae after a new release. With no arguments, every formula is
regenerated from its repo's latest release:

```sh
bin/generate-formula.sh
```

To regenerate one formula, or pin it to a version, name it:

```sh
bin/generate-formula.sh tuber 0.17.0
bin/generate-formula.sh tuber-tui
bin/generate-formula.sh tuber-cli 0.21.0
```

`tuber` and the client tools are versioned separately, so don't pass a version
with `all`: it would be applied to every formula.

Update the version table above to match.

## License

MIT
