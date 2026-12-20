# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.0/chai-darwin-arm64.tar.gz"
      sha256 "598820dfd6ce82ff87bdc398126e5bd2bdd6b19ccc23ee7580ae89370079f631"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.0/chai-darwin-x86_64.tar.gz"
      sha256 "bdb132da19b359144a404098e2ad8be15c8bd360e4a2f29547387f3c168045db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.0/chai-linux-arm64.tar.gz"
      sha256 "d39c1a77b2ec8c93e3c4a7541c0fff0323e615a672cbeeb1cee78414ced6b73e"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.36.0/chai-linux-x86_64.tar.gz"
      sha256 "c49b5905aec4457743073f061ae86a368708737f8b8899fe3f14d976bd89ec56"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
