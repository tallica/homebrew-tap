class IncusCompose < Formula
  desc "Drop-in replacement for docker compose that runs your compose.yaml on Incus"
  homepage "https://incus-compose.org"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.1/incus-compose_1.5.1_darwin_arm64.tar.gz"
      sha256 "7fd97f0e1abb004dc2176b9799ca2401acfd10557ae4207665fdf1f595100804"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.1/incus-compose_1.5.1_darwin_amd64.tar.gz"
      sha256 "7fb07a3456ab4d452140a5fb3a6670d0fb69715163f230464a43fa68a977b852"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.1/incus-compose_1.5.1_linux_arm64.tar.gz"
      sha256 "c6dac27c9b19d11436960aea0cbce627f5b00c8f08fdca2f67e265bf9919c7b7"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.1/incus-compose_1.5.1_linux_amd64.tar.gz"
      sha256 "7ba4f3ca3f64d32d967814f066e2b59a5672e4c4528ba880dc13d7940f52f77e"
    end
  end

  def install
    bin.install "incus-compose"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-compose version")
  end
end
