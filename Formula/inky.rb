class Inky < Formula
  desc "Transform email templates into email-safe HTML"
  homepage "https://github.com/foundation/inky"
  version "2.0.0-beta.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.12/inky-aarch64-apple-darwin.tar.gz"
      sha256 "6fef27708b1c8121a6d293e183d427543010b4837d051aa21d2d222822f013c7"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.12/inky-x86_64-apple-darwin.tar.gz"
      sha256 "b9352604285ca9bf45e05b55b2a5f009e81a2ec7552005a2e507530b29b370ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.12/inky-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7a703dd43414899ae72d525dbb90efe937cb979a17d1ce845ce579388dd450b"
    else
      url "https://github.com/foundation/inky/releases/download/v2.0.0-beta.12/inky-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1a8da943c621cc0e60fbf35cab8fb2bd0e39612bc4cfea19fe4c40bec2e75b8"
    end
  end

  def install
    bin.install "inky"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inky --version")
  end
end
