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
  version "6.32.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.32.0/greenbelay-6.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "168e263413a3e32ef20fdb4fea5807ad118000b01e4ef18a0e6e2fffef61a2ac"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.32.0/greenbelay-6.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "fcc84c58b60663f163afc78ac476ad22517a26af8c9b35c46df9fff3b64639bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.32.0/greenbelay-6.32.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08d587890ea5328891c4f8be6e788f15a6a75d9aff9300ccb0844034f6acb65f"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.32.0/greenbelay-6.32.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2dde479091e556de0a915ab52a9e151262f7b2fbaab149af7410a34ddd6a30c"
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
