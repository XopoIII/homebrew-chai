# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.2/chai-darwin-arm64.tar.gz"
      sha256 "595ab5b9aca8c38cfa40f316d94cf5492643f808dc161d4a6561641359485654"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.2/chai-darwin-x86_64.tar.gz"
      sha256 "96e691195cde686c5391d8b050dd2e824a5b7ff6bf9e2f283ba932b8b9d51c33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.2/chai-linux-arm64.tar.gz"
      sha256 "a16536a0ab1a223d2ccebe4967929b4700a17a4d0e0a51eec21d867568321c82"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.2/chai-linux-x86_64.tar.gz"
      sha256 "ac0d9d7fcd7738e85551f2d329ff6c90c114b8f168db3922d6990fb459ef5136"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
