cask "wklejam" do
  version "0.5.1"
  sha256 "c2f8c2fae5049a28fdf31be5e05d18b7b29c349bfbe4f4821b6247b5f37a065e"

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
