# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chai"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v#{version}/chai-darwin-arm64.tar.gz"
      sha256 "c8e5a9714f752641abf7dac9e9598bd0906754bd096da195a8f40a9544856cd5"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v#{version}/chai-darwin-x86_64.tar.gz"
      sha256 "14795a3a3903aaad13f256554397ccd243e4aa495f936fe40e2f21ec05c1703d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v#{version}/chai-linux-arm64.tar.gz"
      sha256 "d45bc5cf1de0263a54ce16361b3ccb9940b3d1b819730b24e2c96d06f0822835"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v#{version}/chai-linux-x86_64.tar.gz"
      sha256 "423fb18c3d05efe050a05c24467281c21a75e2a99bf3141e9c2685a52f844eff"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
