class Lazybrew < Formula
  desc "Terminal UI for Homebrew"
  homepage "https://github.com/lthiagol/lazybrew"
  url "https://github.com/lthiagol/lazybrew/archive/refs/tags/v1.4.3.tar.gz"
  sha256 "f5e27c2ad5c27912fb1a498c0dcb69968fbf0e96b2b4616742c67707b3021072"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}"), "./cmd/lazybrew"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/lazybrew --version")
  end
end
