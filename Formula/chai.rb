# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.42.0/chai-darwin-arm64.tar.gz"
      sha256 "9edfd5108ce4bb60ba7012e6c9ce904ce49a5124cd839c3ff604fb886d120401"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.42.0/chai-darwin-x86_64.tar.gz"
      sha256 "00b5979e6e0caba4584df351ad9bb07b341bca9daf30a46dde73035d63a241ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.42.0/chai-linux-arm64.tar.gz"
      sha256 "ea0631994ffd978ebf2a45132881157e8bae50937e87236cc1892f4f6ec6bf98"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.42.0/chai-linux-x86_64.tar.gz"
      sha256 "163e79011fd547d1054054f4a68711f61c001ea025c2e26bcf14df7754a0d829"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
