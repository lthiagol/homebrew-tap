class CodingCrew < Formula
  desc "Task management for coding agents, with TUIs for the work and the flow"
  homepage "https://github.com/lthiagol/coding-crew"
  url "https://github.com/lthiagol/coding-crew/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "45426f44cb9fdbe1798a84c59e7f08443a535c9bddebeaf572a94e4b8db7173f"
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
