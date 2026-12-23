# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.44.0/chai-darwin-arm64.tar.gz"
      sha256 "46f7263b68eee4bef87a611bcdae8e8e2ca7805f3ccf20ad187bbcdcfe76caa3"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.44.0/chai-darwin-x86_64.tar.gz"
      sha256 "9de018ae1617e00e48a82c74d0a80c33088da895b97ef451d9433a9de19fbfbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.44.0/chai-linux-arm64.tar.gz"
      sha256 "1d48c5c570190bd120bddfeb2f0f11f31d0826362f3a66c467c49cc38a9cf079"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.44.0/chai-linux-x86_64.tar.gz"
      sha256 "e8df05211e12277e5a8e0b594df9aa00f26604694121ddc2499bdedb35845abf"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
