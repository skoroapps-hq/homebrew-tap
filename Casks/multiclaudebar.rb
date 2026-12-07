cask "multiclaudebar" do
  version "1.1"
  sha256 "93daf29c5d52565f287eee86e4d15c0b87565f268206e8b5cc25e17ed30506b1"

  url "https://github.com/skoroapps-hq/MultiClaudeBar/releases/download/v#{version}/MultiClaudeBar-#{version}.zip"
  name "MultiClaudeBar"
  desc "Menu bar app showing Claude Code usage limits for multiple accounts"
  homepage "https://github.com/skoroapps-hq/MultiClaudeBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MultiClaudeBar.app"

  uninstall quit:       "com.skoroapps.MultiClaudeBar",
            login_item: "MultiClaudeBar"
end
