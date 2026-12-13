cask "cornetta" do
  version "0.4.0"
  sha256 "5208a8f4d988244db87e95fa8b2f3efe587a13350e0a65db8ec5778c68d526fb"

  url "https://github.com/stellakamikaze/cornetta/releases/download/v#{version}/Cornetta-#{version}.dmg"
  name "Cornetta"
  desc "Call recorder: your voice and the others' in one file, with any app"
  homepage "https://github.com/stellakamikaze/cornetta"

  disable! date: "2026-12-13", because: :discontinued

  depends_on macos: :sonoma

  app "Cornetta.app"

  zap trash: [
    "~/Library/Application Support/Cornetta",
    "~/Library/Caches/com.stellakamikaze.cornetta",
    "~/Library/HTTPStorages/com.stellakamikaze.cornetta",
    "~/Library/Logs/Cornetta",
    "~/Library/Preferences/com.stellakamikaze.cornetta.plist",
  ]

  caveats <<~EOS
    Cornetta is free and not notarized by Apple. On first launch macOS blocks it:
    open System Settings > Privacy & Security and click "Open Anyway". Once is enough.
    Recordings go to ~/Music/Cornetta and never leave your Mac.
  EOS
end
