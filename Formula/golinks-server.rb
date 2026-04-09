# Homebrew formula for the golinks server.
# This file is auto-updated by the release workflow — do not edit version/sha manually.
class GolinksServer < Formula
  desc "Self-hosted golinks redirect server with web dashboard"
  homepage "https://github.com/billcobbler/golinks"
  version "0.0.4"

  on_macos do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-server-darwin-arm64.tar.gz"
      sha256 "92be6158b240540f0f76499df074887b5be6790171c18850d47283bb9c57fb9e"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-server-darwin-amd64.tar.gz"
      sha256 "a10997d182ceb9105f3b89610cc6a7260c66546c60906738cc4e2795b63fad81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-server-linux-arm64.tar.gz"
      sha256 "adf09a94646e807fcd862f63d6155b39febbe810365ac0b5848dce7bc8ad7281"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-server-linux-amd64.tar.gz"
      sha256 "7a6a9d41552a87203d6cc902375cc2a0caf8de4acee0c10fe56995c8d275002a"
    end
  end

  def install
    bin.install "golinks-server"
    (var/"golinks").mkpath
  end

  service do
    run [opt_bin/"golinks-server"]
    environment_variables GOLINKS_DB: var/"golinks/golinks.db",
                          GOLINKS_PORT: "8080"
    keep_alive true
    log_path var/"log/golinks-server.log"
    error_log_path var/"log/golinks-server-error.log"
  end

  test do
    port = free_port
    env = { "GOLINKS_PORT" => port.to_s, "GOLINKS_DB" => "#{testpath}/test.db" }
    pid = fork { exec(env, "#{bin}/golinks-server") }
    sleep 1
    assert_match "ok", shell_output("curl -sf http://localhost:#{port}/-/api/health")
  ensure
    Process.kill("TERM", pid)
  end
end
