# Rendered by Cocycles/bitx's release workflow (scripts/homebrew-formula.sh) for each release: don't edit by hand.
class Bitx < Formula
  desc "Native Bit CLI: software units, their APIs and dependents, in your Git repos"
  homepage "https://github.com/Cocycles/bitx"
  version "0.1.0-beta.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.3/bitx-0.1.0-beta.3-aarch64-apple-darwin.tar.gz"
      sha256 "1e62c9e40a1c792e4df3e8ef9d3714e815388ee27b0050cdcdab7db86c191803"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.3/bitx-0.1.0-beta.3-x86_64-apple-darwin.tar.gz"
      sha256 "8185a24e59ca276644f3e07908b6b6da60436ca800ed47cbe499111fdb056ae3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.3/bitx-0.1.0-beta.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a981c84ebf33e797dc56398de1763a545ecd32051301cfc31fd9cdbd68c46b6"
    end
    on_intel do
      url "https://github.com/Cocycles/bitx/releases/download/v0.1.0-beta.3/bitx-0.1.0-beta.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dde36597225cec0a752789ad89e520a082a8b6bd45c32f3ac4259ff702f31de3"
    end
  end

  def install
    bin.install "bitx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitx --version")
  end
end
