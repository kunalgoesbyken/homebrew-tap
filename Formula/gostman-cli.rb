class GostmanCli < Formula
  desc "Gostman command line: run API collections in CI, mock, capture, and MCP for agents"
  homepage "https://github.com/kunalgoesbyken/gostman"
  version "1.33.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-arm64.tar.gz"
      sha256 "5311373ff56c5c2456fc11efb93db913f06996645b7f446386b8a59de875c517"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-amd64.tar.gz"
      sha256 "01e42dea4e8e173fae2e7e1850a54a2557c4254350be3248d5ea334ab6e6aca0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-arm64.tar.gz"
      sha256 "c7d82a1cfbfd443178b518bc94c8fa9620f4081bd639a7751ce03b895b2a4f8d"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-amd64.tar.gz"
      sha256 "090601c31f5c4a6fdc4b2b576e1a506ffb14887cf59167dfe3abffccca9f0f7c"
    end
  end

  def install
    bin.install "gostman"
  end

  test do
    assert_match "gostman", shell_output("#{bin}/gostman help 2>&1")
  end
end
