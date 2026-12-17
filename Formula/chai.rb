# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.31.1/chai-darwin-arm64.tar.gz"
      sha256 "10a1ef294ac44de0d53484b19927edc921aab10c03590130f5315a31eacb6bfc"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.31.1/chai-darwin-x86_64.tar.gz"
      sha256 "6f0bb25707287d2e40d4433acd45e9dc7db27e9a6d4197f801a7a9599e59729e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.31.1/chai-linux-arm64.tar.gz"
      sha256 "ade7601dbd871cfc8a574b3c319bb94f86bb4ca4d8e252b72125cff8cb06105c"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.31.1/chai-linux-x86_64.tar.gz"
      sha256 "966b30ed865dec67a7db79d8d10d6ec316902799ef03871b6e3f2478a167bf4b"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
