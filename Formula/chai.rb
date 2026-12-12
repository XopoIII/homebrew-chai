# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.0/chai-darwin-arm64.tar.gz"
      sha256 "12613d18d10c2ec2d3d2c05df7c681b1b61c9d40abe6a6bbefdc34834013257e"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.0/chai-darwin-x86_64.tar.gz"
      sha256 "8a27a4dbef314ba3a4eaf1634941c81e56a447e52bad46992f2b275b37680c08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.0/chai-linux-arm64.tar.gz"
      sha256 "5b77c27d859779e67085d757996b3730883771b7b4ece6d4ef293a27f1350aa9"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.24.0/chai-linux-x86_64.tar.gz"
      sha256 "8ace4326522fb6762bc16533fd71bbf539ea251c9faea6a629f0c1589794982c"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
