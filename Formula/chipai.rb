# typed: false
# frozen_string_literal: true

class Chipai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chipai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.1/chipai-darwin-arm64.tar.gz"
      sha256 "4164259680d420c8ac5efd4523220e72564f0357fcb3982f1f5caaeef74e9ec1"
    end

    on_intel do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.1/chipai-darwin-x86_64.tar.gz"
      sha256 "3baa40e16853e5480485f86c1f234448c792a66b8707538888702a7fc72d1d72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.1/chipai-linux-arm64.tar.gz"
      sha256 "20ff5e9959966eb25fb393b6facfaab78bf208504e313becfe0182be491fa040"
    end

    on_intel do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.1/chipai-linux-x86_64.tar.gz"
      sha256 "6465685612397796e940f692cac0dfc827f8eed616f53207941f5cfeae296751"
    end
  end

  def install
    bin.install "chipai"
  end

  test do
    assert_match "chipai", shell_output("#{bin}/chipai --version")
  end
end
