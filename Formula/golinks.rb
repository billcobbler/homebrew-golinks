# Homebrew formula for the golinks CLI.
# This file is auto-updated by the release workflow — do not edit version/sha manually.
class Golinks < Formula
  desc "CLI tool for managing self-hosted golinks"
  homepage "https://github.com/billcobbler/golinks"
  version "0.0.4"

  on_macos do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-darwin-arm64.tar.gz"
      sha256 "74909509c8e41ce50fd0fd4431e7ddb95c68d2d37f1627c3497872456b1db69b"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-darwin-amd64.tar.gz"
      sha256 "37b96f1c8d46a3895a2ff95d43a6331de5aba3151929ac64c745ba44d42f1570"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-linux-arm64.tar.gz"
      sha256 "e3bf70de3dc76061ddb4d2e5780cf7521117e7f9e0be6b6d4c419b6ddd14685c"
    end
    on_intel do
      url "https://github.com/billcobbler/golinks/releases/download/v0.0.4/golinks-linux-amd64.tar.gz"
      sha256 "212a4397b5af8018983b1fd9d06af5af32a8c8805a4b886937c3d4d4c43d709f"
    end
  end

  def install
    bin.install "golinks"
  end

  test do
    assert_match "golinks", shell_output("#{bin}/golinks --version 2>&1")
  end
end
