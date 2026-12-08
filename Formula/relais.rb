# Homebrew formula for relais.
#
# Prebuilt binaries rather than a source build, for the same reason greentopo's
# and greengate's formulae give: the release workflow already produces and
# checksums them, and compiling a Rust toolchain to arrive at identical bytes
# helps nobody. The sha256 values below are the ones published in SHA256SUMS.
#
# Rewritten by scripts/bump-tap.py in the relais repository, which ASSERTS it
# found four url/sha pairs and a version line rather than hoping a regex
# matched. Keep that shape: four pairs, one `version`, no other release URL.
class Relais < Formula
  desc "Coding-agent execution companion: routing, context, verification, accounting"
  homepage "https://github.com/fredericrous/relais"
  version "0.106.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fredericrous/relais/releases/download/v0.106.0/relais-0.106.0-aarch64-apple-darwin.tar.gz"
      sha256 "1bc16c08dd9a4d3af6db0147c2c523bff9f8a595a273b8021ef9189ac245b7a2"
    else
      url "https://github.com/fredericrous/relais/releases/download/v0.106.0/relais-0.106.0-x86_64-apple-darwin.tar.gz"
      sha256 "44e65bca4e949a9146870e88b248472ae8d3e11f66c3580dcc41e942962a456b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fredericrous/relais/releases/download/v0.106.0/relais-0.106.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8791ae552a0a08a16982bdbf324d494d49d85a1a1fc015a317dbdf0ec57745fc"
    else
      url "https://github.com/fredericrous/relais/releases/download/v0.106.0/relais-0.106.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cc85c9ccfeb7d9b4b3523196f866a07b79cd74b1ef4cc8f63c4224e62d5e185"
    end
  end

  def install
    bin.install "relais"
    doc.install "SPEC.md"
  end

  def caveats
    <<~EOS
      relais runs nothing until a repository has a policy and your machine
      has granted it trust. In a repository:

        relais doctor                    what is installed and what is missing
        relais init                      write relais.toml, then commit it
        relais plan --task task.json     the route, and the authority hash to trust

      Runs start from Claude Code, through the relais plugin. Install it,
      and remove an older relais hook wiring, once:

        relais install --claude --hooks --user --write

      The trust grant lives in ~/.config/relais/machine.toml — see the
      README. The specification is #{doc}/SPEC.md.
    EOS
  end

  test do
    # `--help` exits 0 and names a subcommand only this tool has.
    assert_match "doctor", shell_output("#{bin}/relais --help")
    assert_match version.to_s, shell_output("#{bin}/relais --version")
    # And it does a real thing in a real place, rather than only proving
    # the binary starts: `init` writes the policy file, and refuses to
    # write it twice (exit 2, by contract).
    system "git", "init", "-q", "--template=", testpath/"repo"
    assert_match %r{wrote \S*/relais\.toml}, shell_output("cd #{testpath}/repo && #{bin}/relais init")
    assert_match "schema_version = 1", (testpath/"repo/relais.toml").read
    assert_match "never overwrites", shell_output("cd #{testpath}/repo && #{bin}/relais init 2>&1", 2)
  end
end
