# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-alpha.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.18/bitx-0.1.0-alpha.18-aarch64-apple-darwin.tar.gz"
      sha256 "79ca429715ca9b3484d8f412eb180ba77e00256412b6977e58b42906ae17bb4e"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.18/bitx-0.1.0-alpha.18-x86_64-apple-darwin.tar.gz"
      sha256 "4ad294bff371ac917839b07259abb4ca813890656fae646918695d763f3fffdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.18/bitx-0.1.0-alpha.18-aarch64-unknown-linux-musl.tar.gz"
      sha256 "232e38285d8f13a8a9d436163e8afa06222c800b0b278f9758b32e9f2d752f8c"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.18/bitx-0.1.0-alpha.18-x86_64-unknown-linux-musl.tar.gz"
      sha256 "add251945192fed29766c8844fe7f453269850fee45075929cfa47014060a7ec"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
