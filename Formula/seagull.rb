class Seagull < Formula
  desc "GitOps for docker hosts, in your terminal"
  homepage "https://github.com/lthiagol/seagull"
  url "https://github.com/lthiagol/seagull/archive/refs/tags/v0.18.1.tar.gz"
  sha256 "89a541ab2bc7887e48c4d4fae1405d1308b53ec8f0d67c8836df66ec1cc1a60d"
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
