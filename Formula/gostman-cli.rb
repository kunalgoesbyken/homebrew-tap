class GostmanCli < Formula
  desc "Gostman command line: run API collections in CI, mock, capture, and MCP for agents"
  homepage "https://github.com/kunalgoesbyken/gostman"
  version "1.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-arm64.tar.gz"
      sha256 "f89e8d9a900e5006de6f94738c3f7fb777c50c202f7ed36040a1c8dd62f6a998"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-amd64.tar.gz"
      sha256 "260b73fdff5db0e672a731cd682b93aeb0d952e42631007a730794046215545a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-arm64.tar.gz"
      sha256 "46810182270372672dc088429662c24174804b0684bd6225f3a0514e2a3a0363"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-amd64.tar.gz"
      sha256 "f85b9ff35632a3c544dc6a67a7e065f2470f263d2561d2443f3c5cd88368c143"
    end
  end

  def install
    bin.install "gostman"
  end

  test do
    assert_match "gostman", shell_output("#{bin}/gostman help 2>&1")
  end
end
