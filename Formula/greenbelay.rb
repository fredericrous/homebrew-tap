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
  version "6.34.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.34.0/greenbelay-6.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "f557d15feca5f59605430a07cf0a8e86852a97e10388068d3cdd68202b1b800a"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.34.0/greenbelay-6.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "406ecf644e573f0eb64757e37c12842ca039dfe1b19b7783f2c6852eb4b13edd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.34.0/greenbelay-6.34.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1aa7e7f312b9a78584934302cde08ef0b50d1ab5aac143911d9cb5f0988c6af5"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.34.0/greenbelay-6.34.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3f8ed07ee0d19448a7e53b41c0d09d43b06ec19987f36bdfc6c661d7496a288"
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
