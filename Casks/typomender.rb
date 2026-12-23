cask "typomender" do
  version "1.38.2"
  sha256 "96d9529bb905abfeebb7939f36a4e521fd34e83b3f6ae8296740d20ddc9468d1"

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
