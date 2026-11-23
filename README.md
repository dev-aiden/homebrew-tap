# dev-aiden/homebrew-tap

Homebrew casks for [Kitroom](https://github.com/dev-aiden/kitroom).

```sh
brew install --cask dev-aiden/tap/kitroom
```

Update with `brew upgrade --cask kitroom`. The cask is pointed at each new Kitroom release automatically (checked every 6 hours).

Kitroom is not code-signed yet. If macOS says the app "is damaged", run once:

```sh
xattr -cr /Applications/Kitroom.app
```
