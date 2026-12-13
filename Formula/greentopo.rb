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
  version "4.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.0/greentopo-4.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "ed91179fe2ce1797e4d1b91901260d1d3e5d5f1b2f15d92f771dcd5cb2783d6f"
    else
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.0/greentopo-4.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "2342e9814c13bafd1d4342171c1bd6a609eae44b10bcdbfdea0c6ac778408375"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.0/greentopo-4.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81a9585a7501b6e76b592ae79f682dca1fc90e24a26358285d222c75d708527e"
    else
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.0/greentopo-4.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ca931899cfe8945328c5161223afe45c28af1a0c85f4a9f357be4d623101227"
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
