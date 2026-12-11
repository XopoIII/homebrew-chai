# typed: false
# frozen_string_literal: true

class Chipai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chipai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chipai/releases/download/v0.22.0/chipai-darwin-arm64.tar.gz"
      sha256 "84730e9221b01eca2a54e30aa319bbbf19274a887254b94a45b2ce695d079037"
    end

    on_intel do
      url "https://github.com/XopoIII/chipai/releases/download/v0.22.0/chipai-darwin-x86_64.tar.gz"
      sha256 "105c2432416e9661b5bc59d027f0033191cd2b306ef62fde1d6b1466754e2e19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chipai/releases/download/v0.22.0/chipai-linux-arm64.tar.gz"
      sha256 "09d44b8c9fb5259912c47f03afd0c912e1ea239cd3fa234053830072bb050d13"
    end

    on_intel do
      url "https://github.com/XopoIII/chipai/releases/download/v0.22.0/chipai-linux-x86_64.tar.gz"
      sha256 "881340573f97c7c8058c7e742816c342a0ce9e5ebe20e5d6d140f7e1b625ce5f"
    end
  end

  def install
    bin.install "chipai"
  end

  test do
    assert_match "chipai", shell_output("#{bin}/chipai --version")
  end
end
