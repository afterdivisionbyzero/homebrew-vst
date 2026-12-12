cask "jst-freqsniper" do
  version "1.0.2"
  sha256 "c0bdade709614d25ff03e7ab3baf0873f141b714922402770cadb9481ee52001"

  url "https://members.urm.academy/wp-content/uploads/2023/12/FreqSniper-v#{version}_Mac.zip"
  name "FreqSniper"
  desc "Resonance-removal EQ audio plugin"
  homepage "https://www.nailthemix.com/free-freqsniper-plugin"

  depends_on :macos

  pkg "FreqSniper v#{version} Installer.pkg"

  uninstall pkgutil: [
    "com.urm.aax.pkg.FreqSniper",
    "com.urm.au.pkg.FreqSniper",
    "com.urm.pdf.pkg.FreqSniper",
    "com.urm.presets.pkg.FreqSniper",
    "com.urm.vst3.pkg.FreqSniper",
  ]
end
