cask "multiclaudebar" do
  version "1.0"
  sha256 "87fb7d480e30eea9562d132d405eff69cfe980cc19de7a9cb042b26dbabd6149"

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
