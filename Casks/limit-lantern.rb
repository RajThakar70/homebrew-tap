cask "limit-lantern" do
  version "0.2.2"
  sha256 "f21936f205141e92865e6bb0e6d8195e6e31149b8e656cf6e8a912e4b199ac4c"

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
