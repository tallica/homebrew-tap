cask "brassy" do
  version "0.18.0"
  sha256 "f47f119026c0bdf2a1fe7a1a0c49b99a4b5e0c5f695c4795e2f2abad4761d5de"

  url "https://github.com/brassy/brassy/releases/download/v#{version}/brassy_#{version}_macos_arm64.zip"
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
