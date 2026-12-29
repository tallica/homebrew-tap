class Brassyd < Formula
  desc "Self-hosted music server for WiiM and other network players"
  homepage "https://github.com/brassy/brassy"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brassy/brassy/releases/download/v0.17.1/brassyd_0.17.1_darwin_arm64.tar.gz"
      sha256 "aac1ddb200b4323e96eddc0478be0da3db2b40d9dc4028e6e97f9f4e4d16d35e"
    end
    on_intel do
      url "https://github.com/brassy/brassy/releases/download/v0.17.1/brassyd_0.17.1_darwin_amd64.tar.gz"
      sha256 "1a99bba974d8c0a0c86b7be0296c64d8f567dd228b4e5f481338358ff81e36c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brassy/brassy/releases/download/v0.17.1/brassyd_0.17.1_linux_arm64.tar.gz"
      sha256 "bf6ba860b8682e2922e21877338545bd6489bb98b6f5c1671965fa7aee63e738"
    end
    on_intel do
      url "https://github.com/brassy/brassy/releases/download/v0.17.1/brassyd_0.17.1_linux_amd64.tar.gz"
      sha256 "241efde39b4250ee85ea57e88a4bf0a3b3c78d9dfb319358bafa0b464d826246"
    end
  end

  def install
    bin.install "brassyd"
    pkgshare.install "deploy/config.example.yaml"
  end

  def caveats
    <<~EOS
      Once brassyd is running, open http://localhost:8080 and add your music
      folders in Settings.
    EOS
  end

  service do
    run opt_bin/"brassyd"
    keep_alive successful_exit: false
    environment_variables PATH: std_service_path_env
    log_path var/"log/brassyd.log"
    error_log_path var/"log/brassyd.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brassyd --version 2>&1")

    address = "127.0.0.1:#{free_port}"
    pid = spawn bin/"brassyd", "--data", testpath/"data", "--listen", address, "--no-upnp", "--no-slimproto"
    begin
      sleep 3
      system bin/"brassyd", "--healthcheck", "--listen", address
    ensure
      Process.kill "TERM", pid
      Process.wait pid
    end
  end
end
