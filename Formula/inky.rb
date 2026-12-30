class Inky < Formula
  desc "Transform email templates into email-safe HTML"
  homepage "https://github.com/foundation/inky"
  version "2.0.0-beta.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.13/inky-aarch64-apple-darwin.tar.gz"
      sha256 "ebd82841b5b29fda21ceb2067f315bf93cdaff860166a6e6c4202d9eba861e37"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.13/inky-x86_64-apple-darwin.tar.gz"
      sha256 "7f72c89aa670e0caea054ee0b40da4b54a10e7714b75982c8b5c46b902ce4bda"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.13/inky-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82a57340fd34bf484e584e7418682bdf1a092ae08a778ed0fb50402b27c1e70a"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.13/inky-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb5da43e7e2321b6e05278abde734a4b8574a4ec62f3e5c710b862e00bc01e31"
    end
  end

  def install
    bin.install "inky"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inky --version")
  end
end
