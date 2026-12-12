class Lazybrew < Formula
  desc "Lazy TUI for Homebrew"
  homepage "https://github.com/lthiagol/lazybrew"
  url "https://github.com/lthiagol/lazybrew/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "b33eb09a67e084beedfaca5bbf74a2ee0ee03ea7aea012cf35a9e503f6566961"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./cmd/lazybrew"
  end

  test do
    assert_match "lazybrew", shell_output("#{bin}/lazybrew --help")
  end
end
