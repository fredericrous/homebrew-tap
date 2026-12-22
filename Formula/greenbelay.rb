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
  version "6.37.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.37.0/greenbelay-6.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "e3a4bb077f7604b4a692d5631e539534100bd84c945f2cb6073d9797fb31601b"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.37.0/greenbelay-6.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "b5a637f08a4532dff99b3d0233e091eed77be1cd618705613f6e58ec2e433fc6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.37.0/greenbelay-6.37.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2278c324f27e5d74cea7ebdfac26161a6ce1598dff0d15e3eff52a676af00e4"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.37.0/greenbelay-6.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9c2523aa046a7141b8a22de1e11eddffb4cce041059c27d7358b53490fe2109"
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
