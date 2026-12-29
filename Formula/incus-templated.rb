class IncusTemplated < Formula
  desc "Dynamic, zero-touch reverse proxy configuration for Caddy on Incus"
  homepage "https://templated.incus-compose.org"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0/incus-templated_Darwin_arm64.tar.gz"
      sha256 "c64b6df3fa44ea75c1e62bb906d467d66330f428977af8f71a3b33d8dad04a18"
    end
    on_intel do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0/incus-templated_Darwin_x86_64.tar.gz"
      sha256 "cf48c7d9f8fc403c6a3a1a81b412dd2d48bcbae0482ea7b8134c0bd03a18dc6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0/incus-templated_Linux_arm64.tar.gz"
      sha256 "d6bfceb82159c223b21cfa3c071516c95581d435c0d7bd797041664323cf0fd0"
    end
    on_intel do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0/incus-templated_Linux_x86_64.tar.gz"
      sha256 "7495016f87727cae4ca3972f45c220567fe21483a892a252bf0743be492c2e53"
    end
  end

  def install
    bin.install "incus-templated"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-templated version 2>&1")
  end
end
