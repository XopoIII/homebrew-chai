# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.5/chai-darwin-arm64.tar.gz"
      sha256 "1b1a40fe70f9982de4d3f17721d07188211b65775496f57fdc46af39fa229aac"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.5/chai-darwin-x86_64.tar.gz"
      sha256 "f8d8f805355811352a92a5109fb4129e42a4b112c8b3c942c0128717b5c62934"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.5/chai-linux-arm64.tar.gz"
      sha256 "d6699b0271a8b67f4407d38b7cdc78ad65b4634473236156df551305c1676d58"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.5/chai-linux-x86_64.tar.gz"
      sha256 "e172da944a0b3f2d79b73144b5a3967b99fe66a2a8a6b0d711340abb91b5637b"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
