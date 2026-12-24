# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.45.0/chai-darwin-arm64.tar.gz"
      sha256 "0b6ac6e848fe5ef436b686742a97dd76ba131a23e4c52b4db2f54f76cd466c2a"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.45.0/chai-darwin-x86_64.tar.gz"
      sha256 "d72e08f1aa10f0428faa04e2a0d8a34f726ced17745ee7c904fe2759633a4e48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.45.0/chai-linux-arm64.tar.gz"
      sha256 "8e8f097d5ddd6ab1102b9afc7159d4f2327bd877c0413efcde63e8cac51c72ff"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.45.0/chai-linux-x86_64.tar.gz"
      sha256 "d8a23f60d69916fe313182fd9ef2016fd95f78ced9644fd238911654e07beb68"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
