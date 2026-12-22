class Cante < Formula
  desc "Lyrics overlay for Spotify and macOS Now Playing"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.5.2/cante-v0.5.2-macos-arm64.tar.gz"
  version "0.5.2"
  sha256 "3e3cc1ed6bd5b682700d3c5540ee0e904227d9a204012603de600ff1a0dc7adf"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "cante", "cante-overlay", "cante-spotify", "cante-now-playing", "cante-lyrics"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/cante --help")
  end
end
