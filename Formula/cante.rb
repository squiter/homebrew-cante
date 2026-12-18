class Cante < Formula
  desc "Lyrics overlay for Spotify and macOS Now Playing"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.5.1/cante-v0.5.1-macos-arm64.tar.gz"
  version "0.5.1"
  sha256 "7bbbd9592fe8cc0c190e341980ee23b8130f9cb489f47dc3af6054fd78f55f93"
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
