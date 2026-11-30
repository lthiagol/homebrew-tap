class CodingCrew < Formula
  desc "Task management for coding agents, with TUIs for the work and the flow"
  homepage "https://github.com/lthiagol/coding-crew"
  url "https://github.com/lthiagol/coding-crew/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "78ae0b812cdfd3aa3850b4b82776ed312e12c7effc7b0e7bca909a6411cca1e3"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    # One build of the three binaries, on every core.
    ENV["CARGO_PROFILE_RELEASE_CODEGEN_UNITS"] = "16"
    ENV["CARGO_PROFILE_RELEASE_LTO"] = "false"
    system "cargo", "build", "--release", "--locked",
           "-p", "coding-crew-talita", "-p", "coding-crew-raul", "-p", "coding-crew-hugo"
    bin.install "target/release/talita", "target/release/raul", "target/release/hugo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talita --version")
    assert_match version.to_s, shell_output("#{bin}/raul --version")
    assert_match version.to_s, shell_output("#{bin}/hugo --version")
  end
end
