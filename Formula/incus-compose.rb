class IncusCompose < Formula
  desc "Drop-in replacement for docker compose that runs your compose.yaml on Incus"
  homepage "https://incus-compose.org"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.2/incus-compose_1.5.2_darwin_arm64.tar.gz"
      sha256 "e0f7675b3004abe49f84de55036c12af3e89885cf740d643237dc22b50de4108"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.2/incus-compose_1.5.2_darwin_amd64.tar.gz"
      sha256 "9c8a1b2a3a57233c06dedf962ec12ad7c5555f4e41b3e8db71dce9ed1260fa6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.2/incus-compose_1.5.2_linux_arm64.tar.gz"
      sha256 "96c4fe3fcaca1c79644e8a5e7e40a1b2fc6894f66595ed1f6e6c185972740a86"
    end
    on_intel do
      url "https://github.com/lxc/incus-compose/releases/download/v1.5.2/incus-compose_1.5.2_linux_amd64.tar.gz"
      sha256 "cf15af8f294ba348c6187fc8423015bd9989dcf926fcdcf61d3010d1794012f7"
    end
  end

  def install
    bin.install "incus-compose"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incus-compose version")
  end
end
