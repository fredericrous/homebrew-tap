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
  version "6.19.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.19.0/greenbelay-6.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "7eec0b458464f667c3a154213a6b93d2f73bef4fe8e7a4340dc71cfc2f0ede4c"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.19.0/greenbelay-6.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "e737817114e67a2c333134985d5369fba0160d4a78e2add719be4c4653434bc8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.19.0/greenbelay-6.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8aa0a17ea4020026d21d362bd6fb276c5e68134fbba8f8d668ad784b2c110c7"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.19.0/greenbelay-6.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dafd0973c8bf06457ff7452bb373c295bb167d7dad94068ac249f0206ac6ca97"
    end
  end

  def install
    bin.install "greenbelay"
  end

  def refusing_by_default
    %w[ask-unopened-page block-reinstate pipe-to-tail pkill-option-after-pattern plan-phases-open plan-review-panel suppressions-override workspace-root-write]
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
