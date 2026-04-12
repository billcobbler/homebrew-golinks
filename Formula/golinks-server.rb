# Homebrew formula for the golinks server.
# This file is auto-updated by the release workflow — do not edit version/sha manually.
class GolinksServer < Formula
  desc "Self-hosted golinks redirect server with web dashboard"
  homepage "https://github.com/billcobbler/golinks"
  version "0.0.5"

  on_macos do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-server-darwin-arm64.tar.gz"
      sha256 "3805ddbfbc43b767c2258320eb3b1115d659d5341b94a2dfb4ae79d8c42ccd4b"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-server-darwin-amd64.tar.gz"
      sha256 "13afa45ed8ec8a1611395397b36f5be1ef68823aa26538d3e5c6d33dbb363f05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-server-linux-arm64.tar.gz"
      sha256 "69052308091003da1a6e1dc794a8c4cb25bba97615bb9468b023602565d9548e"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-server-linux-amd64.tar.gz"
      sha256 "c67b0ff17de347c799e01fd2c6e5941b618b43eeff412e1bee23cccbccd136fd"
    end
  end

  def install
    # The binary in the archive has OS/arch suffix, rename it when installing
    binary_name = if OS.mac?
                    Hardware::CPU.arm? ? "golinks-server-darwin-arm64" : "golinks-server-darwin-amd64"
                  else
                    Hardware::CPU.arm? ? "golinks-server-linux-arm64" : "golinks-server-linux-amd64"
                  end
    bin.install binary_name => "golinks-server"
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
