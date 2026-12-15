# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.1/chai-darwin-arm64.tar.gz"
      sha256 "169c2e21e9624ca72b96ccac37cca92004f9d0a52e6a48a5c97936c8666e01ec"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.1/chai-darwin-x86_64.tar.gz"
      sha256 "c18f86f700d681fafaacc6997bde366cdeeedf5a63fd0badb2c6e6fe1f0c09d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.1/chai-linux-arm64.tar.gz"
      sha256 "347f8406e6b37eb574ddf1ba886621fe9add623b80f3779cab3facaf86d2cbbc"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.1/chai-linux-x86_64.tar.gz"
      sha256 "42143c5d61b94af0d32723ec573cf66e508b33eda91c5461a6d934ad6712fdfa"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
