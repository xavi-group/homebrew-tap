class Bb < Formula
  desc "blackbear CLI — your life, from the terminal"
  homepage "https://blackbear.app/agents/"
  version "1.12.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.12.1/bb-v1.12.1-darwin-arm64.tar.gz"
      sha256 "0e4d5dcfee65837a61b33314f7108f77996d0c032574d09e6892d9d4e6015f03"
    else
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.12.1/bb-v1.12.1-darwin-arm64.tar.gz"
      sha256 "0e4d5dcfee65837a61b33314f7108f77996d0c032574d09e6892d9d4e6015f03"
    end
  end

  on_linux do
    url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.12.1/bb-v1.12.1-linux-amd64.tar.gz"
    sha256 "f31982ed8e771dece6372206b15f0e0c88cbd3e94184e15b00d3651dcb375ecf"
  end

  def install
    bin.install "bb"
  end

  test do
    assert_match "bb", shell_output("#{bin}/bb --version")
  end
end
