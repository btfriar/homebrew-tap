# Homebrew tap for Ovi

[Ovi](https://ovi.friar.dev) is a native Mac editor for reviewing what coding agents change.

```sh
brew install --cask btfriar/tap/ovi
```

Newer versions of Homebrew ask you to trust a tap that isn't Homebrew's own before using it.
If the install is refused for that reason, run this first:

```sh
brew tap btfriar/tap && brew trust btfriar/tap
```

This installs `Ovi.app` and the `ovi` command (`ovi .` opens the current folder). Ovi updates
itself; `brew upgrade --cask ovi` works too. It needs an Apple silicon Mac and macOS 12 or later.
