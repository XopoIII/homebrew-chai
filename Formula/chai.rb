# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.0/chai-darwin-arm64.tar.gz"
      sha256 "3e3def54e88f07f3050a109846866cf221deeb912cd0314731ebd34d16680fb8"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.0/chai-darwin-x86_64.tar.gz"
      sha256 "7ef280efaedac3dd8932b1324a7ab787f4473695c545df9b03933567ebe729fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.0/chai-linux-arm64.tar.gz"
      sha256 "7a424ad9457252d83ce44fca49c7da0afb17ac65d08737600db2ba6de08fa7f6"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.0/chai-linux-x86_64.tar.gz"
      sha256 "63976171024c41f2e8fd5d6763afa19143cfe2eb6f5f09c82f5b5972ce469d2e"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
