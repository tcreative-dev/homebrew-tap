cask "typomender" do
  version "1.37.8"
  sha256 "cb318d14fadb62283e3b56811c078afe232168b4cc9804d7b998b68fed56d092"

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
