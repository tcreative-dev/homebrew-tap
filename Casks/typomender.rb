cask "typomender" do
  version "1.37.16"
  sha256 "c70d7ace2be0a9d93029afa4ba2f7aa00288b9849699b5fcd26a7aa966a386b5"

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
