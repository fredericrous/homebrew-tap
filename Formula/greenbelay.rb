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
  version "6.26.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.1/greenbelay-6.26.1-aarch64-apple-darwin.tar.gz"
      sha256 "d44b7c23da0de1574dbbf5e5c17579927751a297a43634834eca7a1a40ae16b9"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.1/greenbelay-6.26.1-x86_64-apple-darwin.tar.gz"
      sha256 "9237f1e924cfc2e711ae08f263d75b58a1e9ece8fc16c839b5a2b9ffe96d75a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.1/greenbelay-6.26.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "309ca1ceeb16eb70d04dbe394e9fbe93e17601d95f0dd3904b69af814c5c84d9"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.26.1/greenbelay-6.26.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "494335fbc8fbc7879057fb7ea42b419b5a3c917b864aee17fdedadd4bf5ff2b8"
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
