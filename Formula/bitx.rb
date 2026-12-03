# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-alpha.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.15/bitx-0.1.0-alpha.15-aarch64-apple-darwin.tar.gz"
      sha256 "9fc450e73a04b279956651b3fec7ebcdc962b00f45ab24e719e98d41b264e5b1"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.15/bitx-0.1.0-alpha.15-x86_64-apple-darwin.tar.gz"
      sha256 "a643333af229a5ef6884806eb1b1b63486f0c9650102ecba631c04ce68deb549"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.15/bitx-0.1.0-alpha.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7151bcb0c0dc6e29bebaa2b698f458656dcf86d841b2ed0c996157afbffcfc33"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.15/bitx-0.1.0-alpha.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "28613c422106215a1b151f7b2b4f40af2b69ee5d630bfe723d07c8bba0a56d63"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
