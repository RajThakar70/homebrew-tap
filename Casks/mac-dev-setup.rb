cask "mac-dev-setup" do
  version "0.1.0"
  sha256 "6467395a424845f33193c5f1f13bd34f7fd2c34df21d3736309790aa7b53e56a"

  url "https://github.com/RajThakar70/mac-dev-setup-bash/releases/download/v#{version}/Mac-Dev-Setup-#{version}.zip"
  name "Mac Dev Setup"
  desc "Wizard that sets up a Mac for development"
  homepage "https://github.com/RajThakar70/mac-dev-setup-bash"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Mac Dev Setup.app"

  zap trash: [
    "~/Library/Caches/io.github.rajthakar70.macdevsetup",
    "~/Library/Preferences/io.github.rajthakar70.macdevsetup.plist",
  ]

  caveats <<~EOS
    Mac Dev Setup is not notarized by Apple. On first launch macOS blocks it:
    open System Settings > Privacy & Security and click "Open Anyway".
    Later updates install from inside the app.
  EOS
end
