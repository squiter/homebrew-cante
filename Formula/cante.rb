class Cante < Formula
  desc "Spotify lyrics overlay for macOS"
  homepage "https://github.com/squiter/cante"
  version "0.3.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/squiter/cante/releases/download/v#{version}/cante-v#{version}-macos-arm64.tar.gz"
  sha256 "b32255633a30dba52d3f4ccfdbb0956d4ae06318e22e546613284ce4f1338b23"

  def install
    bin.install "cante", "cante-overlay", "cante-spotify", "cante-lyrics"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/cante --help")
  end
end
