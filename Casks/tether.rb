cask "tether" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "739930aeba0634c15bc9f667bfeacf969d72245a3353a9f0e549dab6ea29f461",
         intel: "635d724eac9aac754ca156be351a2a7f8ec64baf0f41179a833f601b9024581d"

  url "https://github.com/kewldan/tether/releases/download/v#{version}/Tether_#{version}_#{arch}.dmg"
  name "Tether"
  desc "Desktop GUI for Android Debug Bridge"
  homepage "https://github.com/kewldan/tether"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Tether.app"

  zap trash: [
    "~/Library/Application Support/dev.kewldan.tether",
    "~/Library/Caches/dev.kewldan.tether",
    "~/Library/Preferences/dev.kewldan.tether.plist",
    "~/Library/Saved Application State/dev.kewldan.tether.savedState",
    "~/Library/WebKit/dev.kewldan.tether",
  ]
end
