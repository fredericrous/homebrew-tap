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
  version "6.31.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.31.0/greenbelay-6.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "a7528ca54b9c1b7894e9add4e21fba36fae8e9b4bf6142235dd4b694e74f7749"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.31.0/greenbelay-6.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "7d8014f084bc2ec28ef460beb95ef5438ab5b11b07520a0ac1f07b5060e0ca32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.31.0/greenbelay-6.31.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3e72820a633ca83487a67e3ea9451468fc05a30b3b18a2662019726dd5b21d9"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.31.0/greenbelay-6.31.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e919fc2db9cd3b9f885b257299a31e3f1a355088e8df3b6a368a951dd650333"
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
