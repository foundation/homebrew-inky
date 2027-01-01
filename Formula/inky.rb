class Inky < Formula
  desc "Transform email templates into email-safe HTML"
  homepage "https://github.com/foundation/inky"
  version "2.0.0-beta.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.16/inky-aarch64-apple-darwin.tar.gz"
      sha256 "e07b22537dc8ef293bbef0d5169fd5a2590459a0638767bc8f7e19cef98bc71a"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.16/inky-x86_64-apple-darwin.tar.gz"
      sha256 "495c54429cab9d9b14b1c0e4bfed356a966a3931c3875eb4df3b12b03b60cb9e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.16/inky-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cee4103c45b8a70eee43d53b4f28262a00db583c6e20513cb81d0736a65f8644"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.16/inky-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d66732a8871e1f0c3ecc6a21c2d070e2dfe4c8f704ac73c9e05e1641862d9689"
    end
  end

  def install
    bin.install "inky"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inky --version")
  end
end
