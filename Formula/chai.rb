# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.33.1/chai-darwin-arm64.tar.gz"
      sha256 "54aba7bee2350e78ddf5a8a0b4e5869ae2c4ef3b13eb53b7a9b875f7df72cf30"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.33.1/chai-darwin-x86_64.tar.gz"
      sha256 "79ccb4f684c69d411863c2aace037995bab8311ae8240d9e06063ffcfaf099ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.33.1/chai-linux-arm64.tar.gz"
      sha256 "bec2a41886fed274d981bb35efca729dea5713893c0f39578697a0c6b1fd8cae"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.33.1/chai-linux-x86_64.tar.gz"
      sha256 "d27e7d44bec8c4490c7147e39ad34288985931e4ccea2e382303351f1139b81e"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
