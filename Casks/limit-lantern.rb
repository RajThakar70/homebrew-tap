cask "limit-lantern" do
  version "0.2.1"
  sha256 "4ee413eef354086ade4ae116b6dc01d1303a7800af005ca81526c34f4d4f0129"

  url "https://github.com/RajThakar70/limit-lantern/releases/download/v#{version}/LimitLantern-#{version}.zip"
  name "Limit Lantern"
  desc "Menu bar tracker for Claude, Codex and Antigravity usage limits"
  homepage "https://github.com/RajThakar70/limit-lantern"

  auto_updates true
  depends_on macos: :sequoia

  app "Limit Lantern.app"

  zap trash: [
    "~/Library/Caches/io.github.rajthakar70.limitlantern",
    "~/Library/Preferences/io.github.rajthakar70.limitlantern.plist",
  ]

  caveats <<~EOS
    Limit Lantern is not notarized by Apple. On first launch macOS blocks it:
    open System Settings > Privacy & Security and click "Open Anyway".
    Later updates install from inside the app.
  EOS
end
