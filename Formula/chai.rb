# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.3/chai-darwin-arm64.tar.gz"
      sha256 "0493379d7acbbc2da2ea4031dbec511c0f88cdb801e4d4f8a4295da34a72936f"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.3/chai-darwin-x86_64.tar.gz"
      sha256 "0a97875eb88432b9aacbad03046a9222b49133a80bcb6a149dd3898080eeca49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.3/chai-linux-arm64.tar.gz"
      sha256 "fd3867f7ad2f9683f7b56ef2b08f9a3b6809539a4bb76b7cb824c6572e46104a"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.18.3/chai-linux-x86_64.tar.gz"
      sha256 "75d8abdf49849e1d19f5f75ddbbd2d26b409edca781cd762e3e826798b797357"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
