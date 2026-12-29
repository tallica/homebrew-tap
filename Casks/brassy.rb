cask "brassy" do
  version "0.17.1"
  sha256 "7c7be378a3f722710f01313000c42aa9c734a717fbd691628889c6b96e1624b2"

  url "https://github.com/brassy/brassy/releases/download/v#{version}/Brassy-#{version}-macos-arm64.zip"
  name "Brassy"
  desc "Desktop app for the Brassy self-hosted music server"
  homepage "https://github.com/brassy/brassy"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Brassy.app"

  zap trash: [
    "~/Library/Application Support/Brassy",
    "~/Library/Caches/Brassy",
    "~/Library/Caches/io.github.brassy.Brassy",
    "~/Library/WebKit/io.github.brassy.Brassy",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple, so macOS blocks its first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine #{appdir}/Brassy.app
  EOS
end
