class CodingCrew < Formula
  desc "Task management for coding agents, with TUIs for the work and the flow"
  homepage "https://github.com/lthiagol/coding-crew"
  url "https://github.com/lthiagol/coding-crew/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2f1fdb73f35196c978b0a0ad3104b900768097c157198f1332878de360b53745"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    %w[talita raul hugo].each do |crate|
      system "cargo", "install", "--locked", "--root", prefix, "--path", "crates/#{crate}"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talita --version")
    assert_match version.to_s, shell_output("#{bin}/raul --version")
    assert_match version.to_s, shell_output("#{bin}/hugo --version")
  end
end
