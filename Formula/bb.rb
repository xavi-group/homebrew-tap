class Bb < Formula
  desc "blackbear CLI — your life, from the terminal"
  homepage "https://blackbear.app/agents/"
  version "1.13.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.13.1/bb-v1.13.1-darwin-arm64.tar.gz"
      sha256 "b59e385d0d32dbd1ab6b7d14b1648304673e69fddf69188b18b9bab6a6fe3c18"
    else
      url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.13.1/bb-v1.13.1-darwin-arm64.tar.gz"
      sha256 "b59e385d0d32dbd1ab6b7d14b1648304673e69fddf69188b18b9bab6a6fe3c18"
    end
  end

  on_linux do
    url "https://blackbear-releases.nyc3.cdn.digitaloceanspaces.com/cli/v1.13.1/bb-v1.13.1-linux-amd64.tar.gz"
    sha256 "ab53aecb71bbcecd3a7e8edd6ffed78477d2780b823145fba6b6c837ec2d8db4"
  end

  def install
    bin.install "bb"
  end

  test do
    assert_match "bb", shell_output("#{bin}/bb --version")
  end
end
