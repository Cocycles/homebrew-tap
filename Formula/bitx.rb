# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-alpha.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.16/bitx-0.1.0-alpha.16-aarch64-apple-darwin.tar.gz"
      sha256 "a54f002f0847715a84b95c10eac3bff3392db0e8f63b866ba7f95e5f6ba62439"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.16/bitx-0.1.0-alpha.16-x86_64-apple-darwin.tar.gz"
      sha256 "d945ae30e6f1e25566a0a8b4250a0e084692dd6e55c9ece97850a116b74c0779"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.16/bitx-0.1.0-alpha.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e083e7defa3b4424efb943b4b30552b560bbe80d80dbd54f862fb25b955ae6b6"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.16/bitx-0.1.0-alpha.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7517849cb094481039c9e5e8d3a59da10bfa9205f3fbf57e4bc3bb4cc1917930"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
