# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.19.0/chai-darwin-arm64.tar.gz"
      sha256 "eb88da595937d0b0ab0b7de5d2ddf07d801efa961edfb99fb99b6ef638a1df60"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.19.0/chai-darwin-x86_64.tar.gz"
      sha256 "28d146f2396619bfdf045cedaca3f772f8005e8961ae049b87d03daf6b9b329f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.19.0/chai-linux-arm64.tar.gz"
      sha256 "0d133ed6803753a212d68ff5892d77109e943cc793c7b6279e5cd946e899a81e"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.19.0/chai-linux-x86_64.tar.gz"
      sha256 "354ebf73ebfd454e1127049d3c1eed096db25cbe859cbb5fc20fe1416730b60d"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
