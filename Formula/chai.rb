# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Menu, background service and proxy for Antigravity CLI and AI websites"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.1/chai-darwin-arm64.tar.gz"
      sha256 "4598b83de92025e83b0f3c73e1feb0b774b17eed8e6252c656f1bb0ce4d85ed0"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.1/chai-darwin-x86_64.tar.gz"
      sha256 "55659973cb06ba4859d7413ed0b84d66f592b83cf497048024812f7b2bbb8bfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.1/chai-linux-arm64.tar.gz"
      sha256 "2c418a12614154face37837413f7622c7224cb274beba10a36f655194b1abad4"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.13.1/chai-linux-x86_64.tar.gz"
      sha256 "314bbc009e0be7f39cdaef549a95a47ae7f420f51c52cf38069a4b78af742ee9"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
