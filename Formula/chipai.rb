# typed: false
# frozen_string_literal: true

class Chipai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chipai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.0/chipai-darwin-arm64.tar.gz"
      sha256 "1b61ccb8afe997292833ff07033e7de2bdf7cd9eedd01b4ac163dc6986c596eb"
    end

    on_intel do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.0/chipai-darwin-x86_64.tar.gz"
      sha256 "9713771b778e9d60007003b326c4d42ef7f220379d3ed927a60500803689cefd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.0/chipai-linux-arm64.tar.gz"
      sha256 "61a6c8111d875475299e4dc03410d01ffb5165fe2338eff89cd56368772bc8b5"
    end

    on_intel do
      url "https://github.com/XopoIII/chipai/releases/download/v0.23.0/chipai-linux-x86_64.tar.gz"
      sha256 "fbfd44b55443fb981cef4fc522de399b44c718ea10a245be9a901e30ea992065"
    end
  end

  def install
    bin.install "chipai"
  end

  test do
    assert_match "chipai", shell_output("#{bin}/chipai --version")
  end
end
