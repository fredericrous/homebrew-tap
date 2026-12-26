# Homebrew formula for greenlift, formerly relais.
#
# The source of truth for Formula/greenlift.rb in fredericrous/homebrew-tap:
# the release's `publish-tap` job copies this file there, then rewrites its
# version and its four url/sha pairs from the release's own SHA256SUMS
# (scripts/bump-tap.py), in one tap commit made after the release assets
# exist. It writes no `formula_renames.json` entry and leaves
# Formula/relais.rb alone: the machine cut (relais-modularise raw-fabric)
# adds both after `greenlift migrate`, so no `brew update` moves a machine
# before its state is migrated.
#
# Prebuilt binaries rather than a source build: the release workflow already
# produces and checksums them.
class Greenlift < Formula
  desc "Coding-agent execution companion: routing, context, verification, accounting"
  homepage "https://github.com/greenharness/greenlift"
  version "0.126.2"
  license "MIT"

  conflicts_with "relais", because: "both install a relais binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenlift/releases/download/v0.126.2/greenlift-0.126.2-aarch64-apple-darwin.tar.gz"
      sha256 "0d2fbaf12452785511cf6606089c158a57c2cbc9cef7e3eb3f228b7867e5bc56"
    else
      url "https://github.com/greenharness/greenlift/releases/download/v0.126.2/greenlift-0.126.2-x86_64-apple-darwin.tar.gz"
      sha256 "db952c96904f384153185db7077d37f563f86a6beca609768fc869ad1ea133dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenlift/releases/download/v0.126.2/greenlift-0.126.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42bd44ace5d094e61de73dca23e734c2ab4052f5a746ba8406b8f6b3230cdb3c"
    else
      url "https://github.com/greenharness/greenlift/releases/download/v0.126.2/greenlift-0.126.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c82ad32aabc65b665c765a435272c0d8bc3454cd50c69f916fa2020c87ad0c7"
    end
  end

  def install
    # The old name as a COPY, so hooks and shims baked to `relais` keep
    # running this build. A copy, never a symlink, the same rule
    # `greenlift install` follows.
    cp "greenlift", "relais"
    bin.install "greenlift", "relais"
    doc.install "SPEC.md"
  end

  def caveats
    <<~EOS
      greenlift was called relais. `relais` is installed too, as a copy of
      greenlift. Only if relais ran on this machine, before any other
      greenlift command, from a plain shell with no run or session at work
      (the README's "Coming from relais" has the steps before installing):

        GREENLIFT_STATE_DIR="$HOME/.local/state/relais" greenlift orchestrator stop
        greenlift migrate --dry-run
        greenlift migrate
        greenlift install

      then restart your Claude Code sessions.

      greenlift runs nothing until a repository has a policy and your machine
      has granted it trust. In a repository:

        greenlift doctor                    what is installed and what is missing
        greenlift init                      write greenlift.toml, then commit it
        greenlift plan --task task.json     the route, and the authority hash

      The trust grant lives in ~/.config/greenlift/machine.toml; see the
      README. The specification is #{doc}/SPEC.md.
    EOS
  end

  test do
    # `--help` exits 0 and names a subcommand only this tool has.
    assert_match "doctor", shell_output("#{bin}/greenlift --help")
    # Both names are the same build.
    assert_match version.to_s, shell_output("#{bin}/greenlift --version")
    assert_equal shell_output("#{bin}/greenlift --version"), shell_output("#{bin}/relais --version")
    # And it does a real thing in a real place: `init` writes the policy
    # file, and refuses to write it twice (exit 2, by contract).
    system "git", "init", "-q", "--template=", testpath/"repo"
    assert_match %r{wrote \S*/greenlift\.toml}, shell_output("cd #{testpath}/repo && #{bin}/greenlift init")
    assert_match "schema_version = 1", (testpath/"repo/greenlift.toml").read
    assert_match "never overwrites", shell_output("cd #{testpath}/repo && #{bin}/greenlift init 2>&1", 2)
  end
end
