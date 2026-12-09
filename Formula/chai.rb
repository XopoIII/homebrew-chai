# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.14.0/chai-darwin-arm64.tar.gz"
      sha256 "2d971e6335298dc194b8a9f655f5fd50f29bcf3e3db650d5240c214dd5258c47"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.14.0/chai-darwin-x86_64.tar.gz"
      sha256 "accff9873d9c353322865b655a3cc956631db44d7dd5ba8610c58ce287a67fdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.14.0/chai-linux-arm64.tar.gz"
      sha256 "1fd66580b1d529336b4c4d494f6be77b59ce2c041badc785dad27727a41c5149"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.14.0/chai-linux-x86_64.tar.gz"
      sha256 "62a85ed25a361c1650852a25cdf748a83082244b293a1ebec80c4f18e51b368e"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
