# homebrew-hyprhaven

A dedicated Homebrew tap for [hyprhaven](https://github.com/ktkv419/hyprhaven),
a small daemon that rotates your desktop wallpaper using images from
[wallhaven.cc](https://wallhaven.cc/).

This tap packages the official prebuilt release binaries for macOS and Linux.
It is intentionally separate from the other taps on this account.

## Install

```bash
brew tap ktkv419/hyprhaven
brew trust --formula ktkv419/hyprhaven/hyprhaven
brew install hyprhaven
```

On Homebrew 7 and newer, `brew trust` is required before a third-party tap's
formula can be loaded by short name. It trusts only this formula. If your
Homebrew version has no `trust` command, skip that line.

A one-command alternative that taps and trusts only this formula is:

```bash
brew install ktkv419/hyprhaven/hyprhaven
```

## Usage

```bash
hyprhaven -once    # set one wallpaper and exit
hyprhaven          # rotate every 15 minutes
hyprhaven -h       # list every flag
```

To run it as a background service:

```bash
brew services start hyprhaven
```

The service uses the default 15-minute interval. For custom flags, edit the
launchd plist at `~/Library/LaunchAgents/homebrew.mxcl.hyprhaven.plist` on
macOS (or the systemd unit on Linux), or run hyprhaven under your own
supervisor.

## Upgrade

```bash
brew update
brew upgrade hyprhaven
```

Check for a newer version with:

```bash
brew outdated hyprhaven
```

## Uninstall

```bash
brew services stop hyprhaven
brew uninstall hyprhaven
brew untap ktkv419/hyprhaven
```

## Supported platforms

- macOS on Apple Silicon and Intel
- Linux on x86_64 and arm64

The upstream project also publishes Windows binaries, but Homebrew is not used
on Windows.

## Formula

`Formula/hyprhaven.rb` pins the latest upstream release and verifies the
official checksums. There is no build step: the archives contain a static
binary.

## License

The packaging files in this repository are MIT licensed. Hyprhaven itself is
also MIT licensed and remains copyright of its authors.
