# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.2/chai-darwin-arm64.tar.gz"
      sha256 "c579bcba3dad82f29d64cf1a4df1bd3ebb3197b7a3f8c9efcd74e6ff99a2cbaa"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.2/chai-darwin-x86_64.tar.gz"
      sha256 "a10585ebfbcb1177536865ec420367819d1577ff6fac1463c3edfb8ed4f8f522"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.2/chai-linux-arm64.tar.gz"
      sha256 "a36704c2e2752847854f5cf53c39ac38df036b94aa3a008f5a8f8596601a7f33"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.2/chai-linux-x86_64.tar.gz"
      sha256 "e79789915976710b55db319be65a902a9c17e7fadec4f21d66bd950d514f5852"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
