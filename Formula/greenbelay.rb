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
  version "6.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.20.0/greenbelay-6.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "a550a4db649c3a8fd9c6fcac6c31d68be03193402ae1ea0b9e1be34ed43c4c59"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.20.0/greenbelay-6.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "2e4a3b9365cfe28a82d68468c88b1e0e52f14b442d50fa81a7bff5c243c8c94a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.20.0/greenbelay-6.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04d09eea6a372173ec4c5d397148fe989223c653d6bc6785a944ec88522f4fa0"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.20.0/greenbelay-6.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a5a38a5d3f406b69e6717458794eb9abef559c95cc1570c5fb3f8c959e0e2b7"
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
