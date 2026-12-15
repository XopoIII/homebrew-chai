# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.6/chai-darwin-arm64.tar.gz"
      sha256 "945059a95387f3414c6827b782b8327728dfb4396873f098e4845a3f0871ca43"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.6/chai-darwin-x86_64.tar.gz"
      sha256 "9f31893b961c32431f3135602ab261cbd0c60e64a75cab6c26099defdf655b4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.6/chai-linux-arm64.tar.gz"
      sha256 "1ddc8ae42c6d4101666e7230db65a1fa33d326b93b24b814ebf00cd1cf093283"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.6/chai-linux-x86_64.tar.gz"
      sha256 "d6bdc174299e799c56adc53ec8b8dfa2a31acd4a3a7102073450881b91a3f0cc"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
