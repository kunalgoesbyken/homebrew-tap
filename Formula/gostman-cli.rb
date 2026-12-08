class GostmanCli < Formula
  desc "Gostman command line: run API collections in CI, mock, capture, and MCP for agents"
  homepage "https://github.com/kunalgoesbyken/gostman"
  version "1.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-arm64.tar.gz"
      sha256 "78fcda025cb4f20a32629922051278e584e36ddc6859d204170b45d564a7c345"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-darwin-amd64.tar.gz"
      sha256 "55ac3180daa6e7ac20e62bdf7f6849c0c481bf654f616629b9e94c7ae52cfaa9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-arm64.tar.gz"
      sha256 "46810182270372672dc088429662c24174804b0684bd6225f3a0514e2a3a0363"
    else
      url "https://github.com/kunalgoesbyken/gostman/releases/download/v#{version}/gostman-cli-linux-amd64.tar.gz"
      sha256 "e303e729ef2f7b772b10f01f162806444052a4d0b229b3dc76132da7d219cb08"
    end
  end

  def install
    bin.install "gostman"
  end

  test do
    assert_match "gostman", shell_output("#{bin}/gostman help 2>&1")
  end
end
