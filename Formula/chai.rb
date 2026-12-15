# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.3/chai-darwin-arm64.tar.gz"
      sha256 "d50c2782a578e4f035be20f0f2aead6c729aa63bb731b72c17ca41b87be0900c"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.3/chai-darwin-x86_64.tar.gz"
      sha256 "2885db797c849e74b9caad0971b3dd230057392693167279cb3836a943b47ecc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.3/chai-linux-arm64.tar.gz"
      sha256 "63d1eb965fd74635e6d1c37220669aac9ce83c66fe9b47bcd07a97e90eae41e9"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.3/chai-linux-x86_64.tar.gz"
      sha256 "2daf7bcf927f43ed72bc938dde8582afeb5aa9a978caaa21c42e0fded330509b"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
