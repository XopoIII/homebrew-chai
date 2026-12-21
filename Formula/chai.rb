# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.1/chai-darwin-arm64.tar.gz"
      sha256 "1e892eb27296019f991dcef4e9d47f98878a3b011d551462e267cf4a760f43f6"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.1/chai-darwin-x86_64.tar.gz"
      sha256 "758f036f305c72e4cecbf768a903600aa720a4dc7aa5c5d8047f13a4df25e14a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.1/chai-linux-arm64.tar.gz"
      sha256 "9e25b760c97c9c6d5aa0351271e61baa09f5ef39ee0cc674d5b1147348d36d70"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.1/chai-linux-x86_64.tar.gz"
      sha256 "c72d9dec4fac625091d96ab7d9efa18fbe69cb770f93cb4539b20089b7563fe8"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
