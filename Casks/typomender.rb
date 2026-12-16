cask "typomender" do
  version "1.37.9"
  sha256 "03abe6a7e58cc90464a7067f5df148eb4906cfe7d5dc061a68a8b24e461db2c6"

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
