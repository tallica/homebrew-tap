class Brassyd < Formula
  desc "Self-hosted music server for WiiM and other network players"
  homepage "https://github.com/brassy/brassy"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brassy/brassy/releases/download/v0.18.0/brassyd_0.18.0_darwin_arm64.tar.gz"
      sha256 "77ef2571179736daf94ccd9984985d194d9a61947298627ef9d305f7cca42eba"
    end
    on_intel do
      url "https://github.com/brassy/brassy/releases/download/v0.18.0/brassyd_0.18.0_darwin_amd64.tar.gz"
      sha256 "5f736049dd452c9d249c19c3a5bdd078884fe2e7c72a423001d3cd3699a4e729"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brassy/brassy/releases/download/v0.18.0/brassyd_0.18.0_linux_arm64.tar.gz"
      sha256 "b47f6f7faca2e3f1755528ccf60a07f1c7304dd3b7fc216322e5ee34f71ee138"
    end
    on_intel do
      url "https://github.com/brassy/brassy/releases/download/v0.18.0/brassyd_0.18.0_linux_amd64.tar.gz"
      sha256 "408bf9a9a5ad1ceca5282aaf76eec889b67112d569b621584256902d0e46d8ca"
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
