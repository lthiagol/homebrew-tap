class Seagull < Formula
  desc "GitOps for docker hosts, in your terminal"
  homepage "https://github.com/lthiagol/seagull"
  url "https://github.com/lthiagol/seagull/archive/refs/tags/v0.18.2.tar.gz"
  sha256 "02cd1b3000a9140771b2ba9e4a7790570f907dc85e4f54270b529e388c4709cb"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}"), "./cmd/seagull"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/seagull version")
  end
end
