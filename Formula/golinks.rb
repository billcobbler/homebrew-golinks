# Homebrew formula for the golinks CLI.
# This file is auto-updated by the release workflow — do not edit version/sha manually.
class Golinks < Formula
  desc "CLI tool for managing self-hosted golinks"
  homepage "https://github.com/billcobbler/golinks"
  version "0.0.5"

  on_macos do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-darwin-arm64.tar.gz"
      sha256 "497b8e01dae2d30d9fd0144d01efc0942f72e039e2ea70fb430cb5198ac6a4d6"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-darwin-amd64.tar.gz"
      sha256 "88f1a90a7e7a859ea6ca44ac4f7c570bd589bcd2c5bfcc36d1af3af273d57a05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-linux-arm64.tar.gz"
      sha256 "2b7f99eb06d1346b81e9767614ed2e4d2fb85a19abedfa4a329c928cf28e2485"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.5/golinks-linux-amd64.tar.gz"
      sha256 "f504a54e2747e8faff9a006733938b5828ba784ca4e132c45b10f31aabeaa9bc"
    end
  end

  def install
    # The binary in the archive has OS/arch suffix, rename it when installing
    binary_name = if OS.mac?
                    Hardware::CPU.arm? ? "golinks-darwin-arm64" : "golinks-darwin-amd64"
                  else
                    Hardware::CPU.arm? ? "golinks-linux-arm64" : "golinks-linux-amd64"
                  end
    bin.install binary_name => "golinks"
  end

  test do
    assert_match "golinks", shell_output("#{bin}/golinks --version 2>&1")
  end
end
