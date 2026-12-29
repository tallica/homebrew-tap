cask "wklejam" do
  version "0.4.0"
  sha256 "defb600f3229447da7048c286b33d6f1861cb0aac20c658b5b18eaacf7d1807f"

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
