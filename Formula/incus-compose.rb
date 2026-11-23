class IncusCompose < Formula
  desc "Drop-in replacement for docker compose that runs your compose.yaml on Incus"
  homepage "https://incus-compose.org"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.2/incus-compose_1.4.2_darwin_arm64.tar.gz"
      sha256 "dd99aeb732875fa5e2dc3aa170baee509e9e1776f5a81c98cffe80bb1e22f97e"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.2/incus-compose_1.4.2_darwin_amd64.tar.gz"
      sha256 "c12693f23bc7085abddff1682541924890ec904a5f3328c12979dcb6dd007b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.2/incus-compose_1.4.2_linux_arm64.tar.gz"
      sha256 "6451a0daa4a4cc5e987b93f40a2bdc1569d2fbadca76ebdb5bcf2d8fe2bc78bf"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.2/incus-compose_1.4.2_linux_amd64.tar.gz"
      sha256 "9b0cd9bc0291f3f87853e13ed417222eb69268b712fe5c8af4360e31896b524f"
    end
  end

  def install
    bin.install "incus-compose"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-compose version")
  end
end
