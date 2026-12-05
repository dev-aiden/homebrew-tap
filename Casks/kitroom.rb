cask "kitroom" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "ae1d6154084965e98ba009666349a316ff7218f83bd5dd8b58a1b2fa58306b8f",
         intel: "563ff4c4dbb3acd2547e2628b2187ba2dc6cf06a2945cd58e81647dcd0b8b542"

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
