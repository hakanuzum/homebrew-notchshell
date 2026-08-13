# homebrew-notchshell

Homebrew tap for [Notchshell](https://github.com/hakanuzum/notchshell), a
quake-style drop-down terminal for macOS.

```sh
brew tap hakanuzum/notchshell
brew install --cask notchshell
```

Or in one line:

```sh
brew install --cask hakanuzum/notchshell/notchshell
```

Requires macOS 14 (Sonoma) or later on Apple silicon.

## Updating

Notchshell updates itself through Sparkle, so the cask is marked
`auto_updates true` and `brew upgrade` leaves the installed app alone. The cask
here only matters for a fresh install.

## Uninstalling

```sh
brew uninstall --cask notchshell          # remove the app
brew uninstall --zap --cask notchshell    # and its settings, history and caches
```

## Note on signing

The released app is ad-hoc signed and not notarised, so the cask strips the
quarantine flag after installing — otherwise Gatekeeper refuses to launch it.
That step goes away once the app ships with a Developer ID signature and a
stapled notarisation ticket.
