# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.1/chai-darwin-arm64.tar.gz"
      sha256 "204e098f9f3e9991b9bc290286a6d0c6158920da821ca53f671afd545483749d"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.1/chai-darwin-x86_64.tar.gz"
      sha256 "ec73cbeb7e31ba2ad66de9ac740e2620b114fe9cf07f6604a4526d14c4f0bab5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.1/chai-linux-arm64.tar.gz"
      sha256 "ccb49586aa0f4a8f2983a216cbcc3f52823fb09b1bc0d85b5a6b863278a46f1c"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.1/chai-linux-x86_64.tar.gz"
      sha256 "f58ea3461594a54c9c2ac0e24b363d9447b647b26be1f79e858c56b4da952df0"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
