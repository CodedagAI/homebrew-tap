# CodeDAG Homebrew tap

Homebrew formulae for the [CodeDAG](https://codedag.com) CLI on macOS and Linux.

## Install

```sh
brew install codedagai/tap/codedag
```

This installs two commands, `codedag` and `cdg`, which run the same program. Use the full name
`codedagai/tap/codedag`: Homebrew then trusts this one formula from the tap.

The `codedag-next` formula installs the next version before it becomes the default:

```sh
brew install codedagai/tap/codedag-next
```

`codedag` and `codedag-next` conflict with each other because both install the `codedag` and
`cdg` commands. Install only one of them.

## Upgrade

```sh
brew upgrade codedag
```

If you installed `codedag-next`:

```sh
brew upgrade codedag-next
```

## License

The CodeDAG CLI is proprietary software of Zillion AI LLC, licensed under the
[CodeDAG Terms of Service](https://codedag.com/terms). See [LICENSE](LICENSE).

## Documentation

https://codedag.com/docs
