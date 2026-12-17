# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-beta.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.2/bitx-0.1.0-beta.2-aarch64-apple-darwin.tar.gz"
      sha256 "3611abafa304b81f4acf8bd85987ea4e5ea9495706b18cc87e4edf020afaa28b"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.2/bitx-0.1.0-beta.2-x86_64-apple-darwin.tar.gz"
      sha256 "be8d4dfea5a399f7e1a69740d0c1dfc9b88b2c913bfff279167920085daa6458"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.2/bitx-0.1.0-beta.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8320e19e1a2f37be519d59d7648d0f497e7cdfe955d89e3331d21f500a5d3ef1"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.2/bitx-0.1.0-beta.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1af4ba1a483cdd23fb0996a6bca661aa4400b3f18ac1dd7891d0a4294469790f"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
