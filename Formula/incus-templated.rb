class IncusTemplated < Formula
  desc "Dynamic, zero-touch reverse proxy configuration for Caddy on Incus"
  homepage "https://templated.incus-compose.org"
  version "1.0.0-beta.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0-beta.2/incus-templated_Darwin_arm64.tar.gz"
      sha256 "51b2d4da6a4091d5e3b0811ff3a6e83cab2e9d673c86d2d2a46ab43f69a1ebff"
    end
    on_intel do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0-beta.2/incus-templated_Darwin_x86_64.tar.gz"
      sha256 "3d26cb9230f1c71f90b5fef9f38c147cfaf60573972145e83a42ad914b41bfc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0-beta.2/incus-templated_Linux_arm64.tar.gz"
      sha256 "55b2bc5552af9d51375af88693cc9ed22d5ba7bdb6c7904dc8cad170b9eed72a"
    end
    on_intel do
      url "https://github.com/lxc/incus-templated/releases/download/v1.0.0-beta.2/incus-templated_Linux_x86_64.tar.gz"
      sha256 "4a378b840181a2a960ef4644288ac0cb429b7dedb8c951df87665f3f48c78116"
    end
  end

  def install
    bin.install "incus-templated"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-templated version 2>&1")
  end
end
