cask "autofader" do
  version "1.1.1"
  sha256 "72f096efacb7ff34be59bdd07706e8e8a308678fdf4347a36db5f095c61f8c2c"

  url "https://github.com/El-Olam-Systems/AutoFader-releases/releases/download/v#{version}/AutoFader.dmg"
  name "AutoFader"
  desc "Automatic loudness fader for live streams"
  homepage "https://github.com/El-Olam-Systems/AutoFader-releases"

  app "AutoFader.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/AutoFader.app"]
  end
end
