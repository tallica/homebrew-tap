class IncusCompose < Formula
  desc "Drop-in replacement for docker compose that runs your compose.yaml on Incus"
  homepage "https://incus-compose.org"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.1/incus-compose_1.4.1_darwin_arm64.tar.gz"
      sha256 "c8a63bfec2aa21dfb7be1678c6ddaf1f7b1eb6fef870a7b0d72fd80fa7aa3904"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.1/incus-compose_1.4.1_darwin_amd64.tar.gz"
      sha256 "11034b663ef427a41bdbefd6f5107e8694c2cb8c21baf3f3cbd0716d63c6086c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.1/incus-compose_1.4.1_linux_arm64.tar.gz"
      sha256 "5871d21ff7f0c33060bc280e97155249467e130786d3c4de15d99587b11fc56a"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.4.1/incus-compose_1.4.1_linux_amd64.tar.gz"
      sha256 "fc9a25bbe8dada4d0710dc64e6116e2d0ac73e9f08d5a09fc10c04a3128b9cf2"
    end
  end

  def install
    bin.install "incus-compose"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-compose version")
  end
end
