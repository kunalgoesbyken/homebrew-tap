class GostmanCli < Formula
  desc "Gostman command line: run API collections in CI, mock, capture, and MCP for agents"
  homepage "https://github.com/kunalgoesbyken/gostman"
  version "1.29.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-arm64.tar.gz"
      sha256 "f99114b55a374e970e3daf79da1bb56ac9400e14beb0b83f871da700d35c577c"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-amd64.tar.gz"
      sha256 "018ce3effa14fcd2098b44cf609dcbf0b1243b18cf49903e69b69c78d9d730a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-arm64.tar.gz"
      sha256 "84194ad59aa58c29f3c3d7c7a8172430adf690b7ba5aa52da0f4ab4d819cd123"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-amd64.tar.gz"
      sha256 "e851cf37599068d34fe511c8698f298fe75a34581e888e9f8bec08ad5f86cb9e"
    end
  end

  def install
    bin.install "gostman"
  end

  test do
    assert_match "gostman", shell_output("#{bin}/gostman help 2>&1")
  end
end
