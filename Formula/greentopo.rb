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
  version "4.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.1/greentopo-4.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "e41e48c69ec34fc9cbdc5efb10c69d1d84455537df8c041293a602aee21d031a"
    else
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.1/greentopo-4.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "c27214576aad96cd6d32ffaf867697668670872a8b0064c0a5e42e6c75f52aec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.1/greentopo-4.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fe7e11a54b73d401d0d8dca7c8f344c02792a0325e264e7ad7400a50ad8bd44"
    else
      url "https://github.com/greenharness/greentopo/releases/download/v4.0.1/greentopo-4.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "984b8d77d38af12481a1837847dac623491b6f979670454578439d4e8f32f731"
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
