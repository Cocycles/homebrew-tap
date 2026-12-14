# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-beta.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.0/bitx-0.1.0-beta.0-aarch64-apple-darwin.tar.gz"
      sha256 "bcb7b64193ad6ede5e3d4311f7d7c1679981d647e94d81bb963b57b19eb73111"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.0/bitx-0.1.0-beta.0-x86_64-apple-darwin.tar.gz"
      sha256 "825865a15bae3f2b2f627b0d479b67490bef8d013c8ed75606e4979f5c9eb32d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.0/bitx-0.1.0-beta.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "341820b8c90f0763bd05b03e07aabc4a767273c9f6bff826a056b8defa411d7a"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.0/bitx-0.1.0-beta.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0337fa287e9846c97d65788d1524c5c72073da4cf4c87948117efd9199ea7f31"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
