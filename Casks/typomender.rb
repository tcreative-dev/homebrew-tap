cask "typomender" do
  version "1.37.6"
  sha256 "81c80e2259e5e0b33b4ae4c7fb42516a9418061b8dc3b8c0d191ee7732dc2659"

  url "https://tcreative.app/api/download/typomender/TypoMender-#{version}.dmg?source=brew"
  name "TypoMender"
  desc "Fixes words typed in the wrong keyboard layout while you type"
  homepage "https://tcreative.app/apps/typomender"

  livecheck do
    url "https://tcreative.app/api/releases/typomender"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "TypoMender.app"

  caveats <<~EOS
    TypoMender lives in the menu bar and requires Accessibility permission:
      System Settings → Privacy & Security → Accessibility
  EOS
end
