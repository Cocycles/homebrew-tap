# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-alpha.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.17/bitx-0.1.0-alpha.17-aarch64-apple-darwin.tar.gz"
      sha256 "70b06da4579392e2d3908fe7e3605c152edb21ceb0e8c575bcc1fc0f462f2473"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.17/bitx-0.1.0-alpha.17-x86_64-apple-darwin.tar.gz"
      sha256 "50354c8ccef25fc6940ce0438c03a91c09cdc6d59da4dfc0d0e760d59710be12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.17/bitx-0.1.0-alpha.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a26cfe4a772df98f07bca9e31aff019149e5e03b7c6b3a8d498c66461fb6800d"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-alpha.17/bitx-0.1.0-alpha.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ad02e390c5ff17490929656a8871c554c660bff3bdfb3f69c8b63a6da8a9baa"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
