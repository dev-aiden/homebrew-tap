cask "kitroom" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "c234cafdd47b454944ffb422aa2449cf85fd7f4d4885c6ac76b5ea51697bd1cd",
         intel: "040f13ee5d7672545d6a86c11f14c057540b2493af9410f064700dd1a6e7aa1d"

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
