# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.7/chai-darwin-arm64.tar.gz"
      sha256 "1b71f81fe2a2177026de8a496e83ad250abe59250bebba6431210f57c72dee08"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.7/chai-darwin-x86_64.tar.gz"
      sha256 "0336700ea9f74a47f63acf647f34ae7e897cd8c6610ff340a7bdc389b603f3f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.7/chai-linux-arm64.tar.gz"
      sha256 "79612fedcd77beb777f5d5d08d64065e5105fec9b230a4dc5c3f6b43bc9ddecb"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.7/chai-linux-x86_64.tar.gz"
      sha256 "b9e9a5bbeb99619440d718e5791723abfbbcda1e4551c70c80d5eab1f46efbdb"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
