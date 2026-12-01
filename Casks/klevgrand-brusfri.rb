cask "klevgrand-brusfri" do
  version "1.2.3"
  sha256 :no_check

  url "https://klevgrand.com/api/downloads/file/6a2afbb08fe0ccaa61766c2d"
  name "Brusfri"
  desc "Audio noise reduction plugin"
  homepage "https://klevgrand.com/products/brusfri"

  depends_on :macos

  pkg "Brusfri.pkg"

  uninstall pkgutil: "com.klevgrand.pkg.brusfri.*"
end
