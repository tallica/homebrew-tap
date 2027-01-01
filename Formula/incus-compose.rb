class IncusCompose < Formula
  desc "Drop-in replacement for docker compose that runs your compose.yaml on Incus"
  homepage "https://incus-compose.org"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.3/incus-compose_1.5.3_darwin_arm64.tar.gz"
      sha256 "96fe59def60f478e44709b22f8a4ffd2af6583a89f36f29ccfd3d311e4c151fa"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.3/incus-compose_1.5.3_darwin_amd64.tar.gz"
      sha256 "a835bea7b566846e61e6c83658163d36a9d628f81251c35199906a0ab7bf6371"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.3/incus-compose_1.5.3_linux_arm64.tar.gz"
      sha256 "6329574e0827714ca7b6e4337dbbc2b5d367f95289b5b8d990115ebd513b1767"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.3/incus-compose_1.5.3_linux_amd64.tar.gz"
      sha256 "bb8c1e1ac7af41663aec6136b55167c5f824883316c46cbdfd7222fed28412d7"
    end
  end

  conflicts_with "incus-compose-beta", because: "both install an `incus-compose` binary"

  def install
    bin.install "incus-compose"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-compose version")
  end
end
