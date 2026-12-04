class CodingCrew < Formula
  desc "Task management for coding agents, with TUIs for the work and the flow"
  homepage "https://github.com/lthiagol/coding-crew"
  url "https://github.com/lthiagol/coding-crew/archive/refs/tags/v0.1.11.tar.gz"
  sha256 "fc59510a90934fcd4fd82ad959d031e45e909f2cbd36cf2226f15a4b0fd248eb"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    # Every core, no LTO, one shared target: the crates' common deps build once.
    ENV["CARGO_PROFILE_RELEASE_CODEGEN_UNITS"] = "16"
    ENV["CARGO_PROFILE_RELEASE_LTO"] = "false"
    ENV["CARGO_TARGET_DIR"] = buildpath/"target"
    %w[talita raul hugo].each do |crate|
      system "cargo", "install", *std_cargo_args(path: "crates/#{crate}")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talita --version")
    assert_match version.to_s, shell_output("#{bin}/raul --version")
    assert_match version.to_s, shell_output("#{bin}/hugo --version")
  end
end
