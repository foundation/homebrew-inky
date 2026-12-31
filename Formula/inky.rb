class Inky < Formula
  desc "Transform email templates into email-safe HTML"
  homepage "https://github.com/foundation/inky"
  version "2.0.0-beta.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.15/inky-aarch64-apple-darwin.tar.gz"
      sha256 "4b523109cb3835aa46b244bfafe9d4964c78b9a047913312389db275602699b8"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.15/inky-x86_64-apple-darwin.tar.gz"
      sha256 "f1ef54516b3e6ed4ac78d1d82a3dd1a5b6525b0710c96313b8557d4dcf49ec38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.15/inky-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4131c59b4119feb5b7f101f3c70d21a41a3c374b5964df4230c7f4834961f910"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.15/inky-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed75e97d1ff5dc39951f0eb5ce8d06ab0f4b7de741771780330f1432f2965dbb"
    end
  end

  def install
    bin.install "inky"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inky --version")
  end
end
