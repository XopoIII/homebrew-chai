# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.41.0/chai-darwin-arm64.tar.gz"
      sha256 "d7bb6674f040904014c8279bdd97f37fbb2d43d93bdfbe88dbbaff8bad3ab019"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.41.0/chai-darwin-x86_64.tar.gz"
      sha256 "817e9c15fb2884a1683e1ab428f7f3dca6dccad6aae01fafa278f7afc57bdecc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.41.0/chai-linux-arm64.tar.gz"
      sha256 "8e07d9e5161770c13b56c67b8e9f372f91a6b7f0cf350deb4f6f3f2d8bfe3773"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.41.0/chai-linux-x86_64.tar.gz"
      sha256 "db788a33c9493d5707177f7fd80b35e88c86db85bd628cc1e61f657b7f6c61c7"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
