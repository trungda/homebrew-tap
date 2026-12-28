class Synto < Formula
  desc "Run and supervise many coding agents from one terminal dashboard"
  homepage "https://github.com/trungda/synto"
  url "https://github.com/trungda/synto/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "db8acf6beb28a9a221dc82cb2226bd7d7fb4bdf5c7bafb09623c29960272dba8"
  license "MIT"
  head "https://github.com/trungda/synto.git", branch: "main"

  depends_on "rust" => :build
  depends_on "tmux"

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    # The workspace denies warnings; a newer rustc must not break the build.
    ENV["RUSTFLAGS"] = "--cap-lints=warn"
    system "cargo", "install", *std_cargo_args(path: "crates/synto")
  end

  test do
    ENV["SYNTO_HOME"] = testpath/"home"
    assert_match version.to_s, shell_output("#{bin}/synto --version")
    # Fails unless a recent enough tmux is on PATH.
    assert_match "no workers", shell_output("#{bin}/synto ls")
  end
end
