# typed: false
# frozen_string_literal: true

class Chai < Formula
  desc "Proxy and scoped DNS for AI CLIs and AI websites in a locked region"
  homepage "https://github.com/XopoIII/chai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.30.2/chai-darwin-arm64.tar.gz"
      sha256 "1a9f04395d93364ed2cebfe1c25ce10be9700ad4683b301828104003adc287c8"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.30.2/chai-darwin-x86_64.tar.gz"
      sha256 "39b63ae97225776ae5b6ace0edddfa74a9cf80c4260a786c336cb10435ff582b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XopoIII/chai/releases/download/v0.30.2/chai-linux-arm64.tar.gz"
      sha256 "37eee500455eaccd549caa22b9e6961495eeee285978b926e057d6b5c7bfc68c"
    end

    on_intel do
      url "https://github.com/XopoIII/chai/releases/download/v0.30.2/chai-linux-x86_64.tar.gz"
      sha256 "716e6453a641d9455dcb2ecdb7c68fffae2e029ebefdc7daac6680773060d6ba"
    end
  end

  def install
    bin.install "chai"
  end

  test do
    assert_match "chai", shell_output("#{bin}/chai --version")
  end
end
