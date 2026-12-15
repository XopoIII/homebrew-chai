# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.4/chai-darwin-arm64.tar.gz"
      sha256 "9954567f13a7a14ea5fd38a8b37c8916288c25e491719e76d1f019a1b7fef5d3"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.4/chai-darwin-x86_64.tar.gz"
      sha256 "82a065fa4474ab62b22f1a9a52fc5d2356ef902a899b628eb251f36affdd017d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.4/chai-linux-arm64.tar.gz"
      sha256 "a0a7ede4c8b4faef1a38471b4111af8a43d5e8feb57d9cf278fe9cd70a0330df"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.26.4/chai-linux-x86_64.tar.gz"
      sha256 "e535754bb6cf65c283a3840b186651d47d1c71372078c94140dd675f8cace532"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
