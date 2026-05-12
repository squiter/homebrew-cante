class Cante < Formula
  desc "Spotify lyrics overlay for macOS"
  homepage "https://github.com/squiter/cante"
  url "https://github.com/squiter/cante/releases/download/v0.3.0/cante-v0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "b32255633a30dba52d3f4ccfdbb0956d4ae06318e22e546613284ce4f1338b23"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "cante", "cante-overlay", "cante-spotify", "cante-lyrics"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/cante --help")
  end
end
