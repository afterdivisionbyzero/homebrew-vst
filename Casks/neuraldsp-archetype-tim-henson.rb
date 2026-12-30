cask "neuraldsp-archetype-tim-henson" do
  version "1.0.1"
  sha256 "ad339d7feea1e783a626ff6ffaa47b2e0821bbc74761081475845171d182a606"

  url "https://downloads.neuraldsp.com/file/archetype-tim-henson/v_#{version}/Archetype%20Tim%20Henson%20v#{version}.pkg"
  name "Neural DSP Archetype: Tim Henson"
  desc "Signature guitar plugin by Tim Henson (legacy)"
  homepage "https://neuraldsp.com/plugins/archetype-tim-henson"

  depends_on cask: "ilok-license-manager"
  depends_on macos: :ventura

  pkg "Archetype Tim Henson v#{version}.pkg"

  uninstall pkgutil: [
    "com.neuraldsp.ArchetypeTimHensonAAX.pkg",
    "com.neuraldsp.ArchetypeTimHensonApp.pkg",
    "com.neuraldsp.ArchetypeTimHensonAU.pkg",
    "com.neuraldsp.ArchetypeTimHensonPresets.pkg",
    "com.neuraldsp.ArchetypeTimHensonVST.pkg",
    "com.neuraldsp.ArchetypeTimHensonVST3.pkg",
  ]

  zap trash: ["~/Library/Application Support/Neural DSP/Archetype Tim Henson",
              "/Library/Audio/Presets/Neural DSP/Archetype Tim Henson/User"]
end
