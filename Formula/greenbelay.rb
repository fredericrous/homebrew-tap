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
  version "6.27.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.2/greenbelay-6.27.2-aarch64-apple-darwin.tar.gz"
      sha256 "be0535336c0a34c8508f5ac80f3bf6647c9272965475ab0825ff3b3619d888c8"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.2/greenbelay-6.27.2-x86_64-apple-darwin.tar.gz"
      sha256 "219ae1b32e5769532c9de6609327cb99132c20a3a7f86363999cdaf0bb8d3f80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.2/greenbelay-6.27.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1dd9d779e23626b2e6c3d9a01567ff0f8042a51642076cef5aa936f390c42dd"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.2/greenbelay-6.27.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "74670ee13ffdd1b863d98e0c97ff1d401e166a46aeda560d19cafaec4bebf600"
    end
  end

  def install
    bin.install "greenbelay"
  end

  def refusing_by_default
    %w[ask-unopened-page block-reinstate bot-token-reach pipe-to-tail pkill-option-after-pattern plan-phases-open plan-review-panel suppressions-override survey-trimmed workspace-root-write]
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
