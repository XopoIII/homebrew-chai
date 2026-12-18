# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.32.3/chai-darwin-arm64.tar.gz"
      sha256 "f3a897940889a60bbee13e912598cdd1cbc7af962907334d4bc51c9a525a96d5"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.32.3/chai-darwin-x86_64.tar.gz"
      sha256 "1d650c2e217fd1204770afad6667ad053a66cc5d19aa47c09fda3f20d0f2ff03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.32.3/chai-linux-arm64.tar.gz"
      sha256 "2a5e5d0d248fef8a0dc01ff2fbec0cb68367b2511ef929c7abe6f597d30f4c5c"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.32.3/chai-linux-x86_64.tar.gz"
      sha256 "b10bb227a33e2281845c382a86f7441029339e83f7bdfd7f11e36d6d19a1a9a8"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
