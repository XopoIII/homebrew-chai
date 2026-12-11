# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.4/chai-darwin-arm64.tar.gz"
      sha256 "0506e9ff29b1506d1cdbc1b999e665b3d47da0f8b241c84e40c0832ec516ac12"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.4/chai-darwin-x86_64.tar.gz"
      sha256 "bdb9c9e537e2e55ab5ad0cf4a73c19a7c85e3f41818ac796ba29bb00ad9a89e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.4/chai-linux-arm64.tar.gz"
      sha256 "21040f3779f78a022d836251e097456d877e83d3fe908fbe0205ea6c0d188932"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.4/chai-linux-x86_64.tar.gz"
      sha256 "e5337ca942d45722c6a9317316c27b2a7e0d3d4b9c5cfce444d61edf98b18cf2"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
