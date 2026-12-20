# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.35.0/chai-darwin-arm64.tar.gz"
      sha256 "a291685461526a1c70d14dcbf4244b556dc84e2840134af4b8f5ad11596c885f"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.35.0/chai-darwin-x86_64.tar.gz"
      sha256 "9253d76e3b18b701bcbbf79ad0dcb393d6edcede558eceba52a79b6bdc588eef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.35.0/chai-linux-arm64.tar.gz"
      sha256 "2c61395d0ef7b25ace1113c01b874b6b5d6baa8e35c5bcde0a4aefe918e56c50"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.35.0/chai-linux-x86_64.tar.gz"
      sha256 "cdd07646749d1f4654ea82d0e18e3cc1ebab107ab61c845aafb5423539b119f2"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
