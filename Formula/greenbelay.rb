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
  version "6.35.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.35.0/greenbelay-6.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "98939df779bb4a8c421fba6c9ead144796cb00a4cd56ff764536602944ab70e5"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.35.0/greenbelay-6.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "825ff9418e3d7d0ee2a6b03e5b088014cc637f3668dcf9614edcfc4f9f2a1189"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.35.0/greenbelay-6.35.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d1b6ce2a5fa49f3fa8db633af36c1a960818037e83561ca139471f9ee148d5d"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.35.0/greenbelay-6.35.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2365e6c91ea41188aa56d5f21481eaa4def3cc16bec4b8037107db7f294a4501"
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
