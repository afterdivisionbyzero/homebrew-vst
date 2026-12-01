cask "soundtoys-decapitator@5" do
  version "5.5.5.19885"
  sha256 "01631e0c6accca7d5e18e1717de7917bbf2f3cb6e12d6e59c64834eda470d56e"

  url "https://storage.googleapis.com/soundtoys-download/versions/version_#{version.dots_to_underscores}/Decapitator#{version.major}_#{version}.dmg"
  name "Soundtoys Decapitator"
  desc "Subtle to extreme hardware-modeled saturation"
  homepage "https://www.soundtoys.com/product/decapitator/"

  livecheck do
    url "https://storage.googleapis.com/soundtoys-download/download.json"
    strategy :json do |json|
      json.map do |key, item|
        next unless key.match?("Decapitator#{version.major}_Mac")

        item["fullversion"]
      end
    end
  end

  depends_on :macos

  pkg "Install Decapitator.pkg"

  # The Soundtoys application bundles the install of the iLok License Manager
  # this is often shared with other applications and should not be removed
  # it also isn't removed by the Soundtoys uninstaller
  # pkgutil: "com.paceap.pkg.*"
  # launchctl: "com.paceap.eden.*"
  # delete: "/usr/local/bin/iloktool"
  uninstall pkgutil: "com.soundtoys.Decapitator#{version.major}.*"

  zap trash: "~/Library/Saved Application State/com.soundtoys.RemoveSoundtoys.savedState"
end
