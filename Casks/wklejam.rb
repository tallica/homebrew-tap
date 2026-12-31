cask "wklejam" do
  version "0.6.0"
  sha256 "736c88decf336646b9d3f4c474dfc0186af286cac2ce86d0de5afb03c3fffdd8"

  url "https://github.com/tallica/wklejam/releases/download/v#{version}/wklejam_#{version}_macos.zip"
  name "wklejam"
  desc "Clipboard manager with encrypted history, search, labels and snippets"
  homepage "https://github.com/tallica/wklejam"

  depends_on macos: :ventura

  app "Wklejam.app"

  zap trash: [
    "~/Library/Application Support/wklejam",
    "~/Library/Caches/pl.tallica.wklejam",
    "~/Library/Preferences/pl.tallica.wklejam.plist",
    "~/Library/WebKit/pl.tallica.wklejam",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple, so macOS blocks its first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine #{appdir}/Wklejam.app
  EOS
end
