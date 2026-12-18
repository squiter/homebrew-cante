class Cante < Formula
  desc "Lyrics overlay for Spotify and macOS Now Playing"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.5.0/cante-v0.5.0-macos-arm64.tar.gz"
  version "0.5.0"
  sha256 "ed089c871babdf46518b3ef500d07192566f34b7d8ddfd6d65c6c6ac26bcb0ca"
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
