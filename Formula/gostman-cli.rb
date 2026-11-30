class GostmanCli < Formula
  desc "Gostman command line: run API collections in CI, mock, capture, and MCP for agents"
  homepage "https://github.com/kunalgoesbyken/gostman"
  version "1.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-arm64.tar.gz"
      sha256 "1e948e8a70edf5af67568178a3ec2634138943952837b7254c285c806e8de59b"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-amd64.tar.gz"
      sha256 "e2c82413383eb41553e03d53e477c3dd9ada26d0b5bebb60c62a875a9ad9467b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-arm64.tar.gz"
      sha256 "df6c8964cfffa5d5ca73e7b2dcc583b9214240eae67bd8d233e89a609514e6fc"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-amd64.tar.gz"
      sha256 "4243e44b506bfb439170c50c7b6f39467cf297f019a7464f05ccd793b09275d0"
    end
  end

  def install
    bin.install "gostman"
  end

  test do
    assert_match "gostman", shell_output("#{bin}/gostman help 2>&1")
  end
end
