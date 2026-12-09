# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.2/chai-darwin-arm64.tar.gz"
      sha256 "a595b3a7f219d3cdce6255b11aa586f3bbfd2ccc3d06d0746f058e7b477dce75"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.2/chai-darwin-x86_64.tar.gz"
      sha256 "ba45208b08c460fd092be70059156c0468b264e993d578fd89fb0bcf6cf6e43d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.2/chai-linux-arm64.tar.gz"
      sha256 "e9ea0733a11aa2b21adfdd22e92ef0dd9c05225b889acb17e833cadc867a14a1"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.2/chai-linux-x86_64.tar.gz"
      sha256 "d13dbec3f3625ab422fb8a310e0d3fb2f123e37da726c1116109d706e71c6748"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
