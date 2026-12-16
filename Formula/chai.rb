# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.29.1/chai-darwin-arm64.tar.gz"
      sha256 "79bca5bf9deba91b3f6de625f8c2aecf6d7d282a0134051149273bc3e5aa467b"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.29.1/chai-darwin-x86_64.tar.gz"
      sha256 "97c5f22b2df8db87ddd8e506811bfd8f8240932c0cb684218c183f1a84d54949"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.29.1/chai-linux-arm64.tar.gz"
      sha256 "775b0647d9d6eebfc96fd4a59e2fd88b524d4fa45e445a8169b1a177fd510f67"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.29.1/chai-linux-x86_64.tar.gz"
      sha256 "a165e85e59c05028ff99343e50b60327c33c65afe99e0fcb8966bf381c94d8f7"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
