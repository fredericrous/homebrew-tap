# Homebrew formula for greentopo (was aval, ADR-0072).
#
# Prebuilt binaries rather than a source build, for the same reason amont's
# formula gives: the release workflow already produces and checksums them, and
# compiling a Rust toolchain to arrive at identical bytes helps nobody. The
# sha256 values below are the ones published in SHA256SUMS.
#
# Rewritten by scripts/bump-tap.py in the greentopo repository, which ASSERTS it
# found four url/sha pairs and a version line rather than hoping a regex
# matched. Keep that shape: four pairs, one `version`, no other release URL.
class Greentopo < Formula
  desc "The current architecture decision for a key, as a typed answer"
  homepage "https://github.com/greenharness/greentopo"
  version "3.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greentopo/releases/download/v3.1.0/greentopo-3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "219f621857dff09308d368c63ee81a790d6011f89f4b19eabafb2d043588f97b"
    else
      url "https://github.com/greenharness/greentopo/releases/download/v3.1.0/greentopo-3.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "6cc239ff2b2ccbce3f5429e2d4fd90c70b8c2c64ac8ec5a49badb8a340c650c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greentopo/releases/download/v3.1.0/greentopo-3.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5c6e5c8c07639890bcfe1d0a13cf8dc0f8634fdd062c2c92b0188a3a2e90a34"
    else
      url "https://github.com/greenharness/greentopo/releases/download/v3.1.0/greentopo-3.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48f2739a0255cb1c0978482833a2f17da1228e47d439d3a590c25cc4cd7f056a"
    end
  end

  def install
    bin.install "greentopo"
  end

  def caveats
    <<~EOS
      greentopo answers what is currently decided, from a corpus of
      architecture decision records. It gates nothing until you ask it to:

        greentopo keys                  the decision vocabulary
        greentopo resolve <key>         what is decided, with an exit code
        greentopo hook install          put the heads in front of an agent
        greentopo mcp install --write   the same answers as MCP tools
    EOS
  end

  test do
    # `--help` exits 0 and names a subcommand only this tool has.
    assert_match "resolve", shell_output("#{bin}/greentopo --help")
    assert_match version.to_s, shell_output("#{bin}/greentopo --version")
    # And it answers a real question against a real corpus, rather than only
    # proving the binary starts: a registry, one record, one resolved key.
    (testpath/".adr.yaml").write "dir: docs/adr\nscopes: []\nkeys:\n  a.b:\n"
    (testpath/"docs/adr").mkpath
    (testpath/"docs/adr/0001-one.md").write \
      "---\nid: ADR-0001\nstatus: accepted\ndecisions:\n" \
      "  - key: a.b\n    choice: One\n    first: true\n---\n# one\n"
    assert_match "active", shell_output("cd #{testpath} && #{bin}/greentopo resolve a.b")
  end
end
