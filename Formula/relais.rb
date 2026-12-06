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
  version "0.104.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fredericrous/relais/releases/download/v0.104.0/relais-0.104.0-aarch64-apple-darwin.tar.gz"
      sha256 "d5ccfd6c691ae96ef5f0a2c75b27a1d06ec28af281e1c9416c1c9d577fab0916"
    else
      url "https://github.com/fredericrous/relais/releases/download/v0.104.0/relais-0.104.0-x86_64-apple-darwin.tar.gz"
      sha256 "e5e59b830fd87ab3dd48f3fb036ce9ed5aaa4eb9cfc5eb2af2e02cdd1c7da775"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fredericrous/relais/releases/download/v0.104.0/relais-0.104.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44f8c6bc589d902b2e9a18fead344cdcb9baa7a5de8208e55dadef4e2c2406e7"
    else
      url "https://github.com/fredericrous/relais/releases/download/v0.104.0/relais-0.104.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f2b7f7977e3b0ca507aac9dadd09085697bddace2dd1f9e3bfa34a9148dbc85"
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
