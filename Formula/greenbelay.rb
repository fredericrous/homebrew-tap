# Homebrew formula for greenbelay, formerly greenpiste (and amont-agent).
#
# The source of truth for Formula/greenbelay.rb in fredericrous/homebrew-tap:
# the release's `publish-tap` job copies this file there, rewrites its
# version, its four url/sha pairs and its list of rules that refuse by
# default from the release's own SHA256SUMS and binary
# (scripts/bump-tap.py), records the rename greenpiste -> greenbelay in the
# tap's formula_renames.json and removes Formula/greenpiste.rb, all in one
# tap commit made after the release assets exist. No old-name binary is
# installed (ADR-0071).
class Greenbelay < Formula
  desc "A guard for Claude Code's tool calls"
  homepage "https://github.com/greenharness/greenbelay"
  version "6.23.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.0/greenbelay-6.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "201f5a34099c44bcda8df7fe00b63edb93153e2eb2dea24a7a9c36345b23b4b9"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.0/greenbelay-6.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "c766725f4de1eb23fec8d4f729e8b27951f3a004d6e30b4e49374c8ade1f4dc6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.0/greenbelay-6.23.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "360edaeb6dc5367b180a533faaf74e65104fbda632ed6f2efb00dc15c7cbe89f"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.0/greenbelay-6.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ea8f571675328df20a600de73c036ee2b28e1252d169d48dbfd08f71daf5d5c"
    end
  end

  def install
    bin.install "greenbelay"
  end

  def refusing_by_default
    %w[ask-unopened-page block-reinstate pipe-to-tail pkill-option-after-pattern plan-phases-open plan-review-panel suppressions-override survey-trimmed workspace-root-write]
  end

  def caveats
    <<~EOS
      greenpiste is now greenbelay, and no greenpiste or amont-agent binary
      is installed. Hook entries in ~/.claude/settings.json that call
      greenpiste fail until their command is renamed: replace the greenpiste
      path in each command with the greenbelay one (greenbelay install does not
      recognise greenpiste entries as its own, and would add a second handler
      beside each). When none is left, this prints nothing:

        grep -n greenpiste ~/.claude/settings.json

      Rules that refuse by default: #{refusing_by_default.join(", ")}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/greenbelay --version")
    rules = shell_output("#{bin}/greenbelay rules --json")
    refusing_by_default.each { |id| assert_match id, rules }
  end
end
