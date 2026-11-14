class IncusBeacon < Formula
  desc "Watches OCI registries for newer images of Incus OCI containers"
  homepage "https://github.com/tallica/incus-beacon"
  license "MIT"
  head "https://github.com/tallica/incus-beacon.git", branch: "master"

  depends_on "go" => :build

  on_macos do
    on_arm do
      url "https://github.com/tallica/incus-beacon/releases/download/v0.5.1/incus-beacon_0.5.1_darwin_arm64.tar.gz"
      sha256 "031fa6dd145d1d0ea89d408ca4a96cc0ae73554c2c0355d23ebfe480f02d71db"
    end
    on_intel do
      url "https://github.com/tallica/incus-beacon/releases/download/v0.5.1/incus-beacon_0.5.1_darwin_amd64.tar.gz"
      sha256 "c43944880f0eb20e35e7b39ec37882c912f94b43f9446910a90781d277923547"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tallica/incus-beacon/releases/download/v0.5.1/incus-beacon_0.5.1_linux_arm64.tar.gz"
      sha256 "98830d7ca2d89556b9fc6a2161d4175877fd8e9cd026824feecd67abd8088b0b"
    end
    on_intel do
      url "https://github.com/tallica/incus-beacon/releases/download/v0.5.1/incus-beacon_0.5.1_linux_amd64.tar.gz"
      sha256 "8d2b0dc8d983f32986b30e9dae8f2a2ddc641e5a0af37f32bad5079610349c96"
    end
  end

  def install
    if build.head?
      # Homebrew's HEAD checkout fetches with tagOpt=--no-tags, so `git
      # describe` can't see release tags unless we fetch them ourselves.
      system "git", "fetch", "--tags", "origin"
      system "make", "build"
    end
    bin.install "incus-beacon"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/incus-beacon version"))
  end
end
