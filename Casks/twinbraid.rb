cask "twinbraid" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "7bc6aca46c051f3508c169de51f69bac4a153a1b286459ccc083ed4c35556da2",
         intel: "fd97338507132ec211fc058c3970e90af403c35a2337a13c925633f24de48441"

  url "https://github.com/aaryanbindage/twinbraid/releases/download/v#{version}/Twinbraid-#{version}-mac-#{arch}.dmg"
  name "Twinbraid"
  desc "Run two coding agents (Claude Code, Codex, local models) together on one project"
  homepage "https://github.com/aaryanbindage/twinbraid"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Twinbraid.app"

  zap trash: "~/.twinbraid"

  caveats <<~EOS
    Twinbraid is not signed or notarized yet. If macOS blocks the first launch,
    right-click the app and choose Open, or run:
      xattr -dr com.apple.quarantine /Applications/Twinbraid.app
  EOS
end
