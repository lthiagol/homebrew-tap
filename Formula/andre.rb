class Andre < Formula
  desc "Dotfile manager with a terminal interface"
  homepage "https://github.com/lthiagol/andre"
  url "https://github.com/lthiagol/andre/archive/refs/tags/v2.1.1.tar.gz"
  sha256 "5bcce8b161b9d664e52cb0a7f6c5ad417b664ce2ab06e6f1e7efa9f520d657a9"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}"), "./cmd/andre"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/andre --version")
  end
end
