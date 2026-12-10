cask "kitroom" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "1b5fba601ef32ee7f175a3c804d86b3aa1fad9a1bf72b17b926e92abd0c52198",
         intel: "fd8d67417ca998050ba34581086bef11db97e0424f5e0aa8755c8802ef5e10d9"

  url "https://github.com/dev-aiden/kitroom/releases/download/v#{version}/kitroom-#{version}-mac-#{arch}.dmg"
  name "Kitroom"
  desc "Manage agents, skills, rules and MCP servers for AI coding CLIs"
  homepage "https://github.com/dev-aiden/kitroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Kitroom.app"

  zap trash: [
    "~/.kitroom",
    "~/Library/Application Support/Kitroom",
    "~/Library/Preferences/io.github.devaiden.kitroom.plist",
    "~/Library/Saved Application State/io.github.devaiden.kitroom.savedState",
  ]

  caveats <<~EOS
    Kitroom is not code-signed yet. If macOS says the app "is damaged", run once:
      xattr -cr "#{appdir}/Kitroom.app"
  EOS
end
