# VigilHQ Homebrew Tap

macOS AI agent control center — https://vigilhq.app

## Install

```bash
brew tap Preatan/tap
brew install --cask vigilhq
```

Then open VigilHQ.app. The menu bar icon appears in the top-right. Sign in with your VigilHQ account (browser opens automatically) and pair this Mac.

## Uninstall

```bash
brew uninstall --cask vigilhq
brew untap Preatan/tap
```

## Notes

- **Unsigned beta:** The current build is unsigned while Apple Developer enrollment finalizes. The tap auto-runs `xattr -cr` to clear the quarantine flag after install. If macOS still complains, right-click the app → Open the first time.
- **Production builds** (notarized DMG) land after Apple Developer approval; the install command stays the same.

## Source

Source lives at https://github.com/Preatan/vigilhq (private). The tap here only hosts the Cask formula pointing to the signed build artifact.
