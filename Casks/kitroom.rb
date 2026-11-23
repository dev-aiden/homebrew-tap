cask "kitroom" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "c918c634efe322dacc54d357982e7e7b32456be0215c4f8ab5675b9a66dc62a3",
         intel: "61790eb338129e901137c73c8731564f56b76bf60cdafb3d3109f1d3740006ef"

  url "https://github.com/dev-aiden/kitroom/releases/download/v#{version}/kitroom-#{version}-mac-#{arch}.dmg"
  name "Kitroom"
  desc "Manage agents, skills, rules and MCP servers for AI coding CLIs"
  homepage "https://github.com/dev-aiden/kitroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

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
