# tcreative Homebrew Tap

Homebrew casks for apps by [tcreative](https://tcreative.app).

## TypoMender

Trust the tap and install the latest release:

```bash
brew trust tcreative-dev/tap
brew install --cask tcreative-dev/tap/typomender
```

Or tap first, then install:

```bash
brew tap tcreative-dev/tap
brew trust tcreative-dev/tap
brew install --cask typomender
```

Homebrew 7 requires third-party taps to be trusted explicitly before a cask from the tap
can be loaded.

Upgrade:

```bash
brew upgrade --cask typomender
```

Uninstall:

```bash
brew uninstall --cask typomender
brew untap tcreative-dev/tap
```

TypoMender is a paid app with a 7-day free trial. After the first launch, grant
Accessibility permission in **System Settings → Privacy & Security → Accessibility** and
activate the license key delivered by email after purchase.
