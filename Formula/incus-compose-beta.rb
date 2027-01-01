class IncusComposeBeta < Formula
  desc "Drop-in replacement for docker compose that runs your compose.yaml on Incus"
  homepage "https://incus-compose.org"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.6.0-beta.2/incus-compose_1.6.0-beta.2_darwin_arm64.tar.gz"
      sha256 "6ae90499fa3e36e55a4ad335bd5659c0180f7511cf24f4330e808ec59b97160d"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.6.0-beta.2/incus-compose_1.6.0-beta.2_darwin_amd64.tar.gz"
      sha256 "3d6aa7b23b3f6ea54eb26cb18ccf58f962f0989e6001156ca8559de238f626b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.6.0-beta.2/incus-compose_1.6.0-beta.2_linux_arm64.tar.gz"
      sha256 "3b72c2423548bfa935d42c5f56dc4b9e3c3c6b2f004d67685e9a087644840d3b"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.6.0-beta.2/incus-compose_1.6.0-beta.2_linux_amd64.tar.gz"
      sha256 "8dd275883c812465e7ea2e4dc6e1f802a4ca48f4c46574ad48fb32d9fd8f1a02"
    end
  end

  conflicts_with "incus-compose", because: "both install an `incus-compose` binary"

  def install
    bin.install "incus-compose"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-compose version")
  end
end
