cask "kitroom" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "5aaedeee9ce0687f1b843a9a23f012d77e9e4396ee33671fae80e28fda379e83",
         intel: "cfba16aee86069043b2926d9ca644707aac0fa0879cfb5ddf670a446f704ce0a"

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
