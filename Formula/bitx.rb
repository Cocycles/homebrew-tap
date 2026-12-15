# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-beta.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.1/bitx-0.1.0-beta.1-aarch64-apple-darwin.tar.gz"
      sha256 "495dbb9e8d24600247503393070dbea3226ceddce5f0885145f478eea78b87ed"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.1/bitx-0.1.0-beta.1-x86_64-apple-darwin.tar.gz"
      sha256 "78bb913531260d381b05846d8a3b0ca8f5f83256e0164f485c2b4eb9954a55d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.1/bitx-0.1.0-beta.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3ecef29a699251e686dba89b9f32ca45748ea97617dd27eb7c829635e46c4565"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.1/bitx-0.1.0-beta.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "83463f89e1f6eccc3e3218d2ca33349c42b50c8581ede92ee9971d0011d75494"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
