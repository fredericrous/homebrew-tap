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
  version "6.28.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.1/greenbelay-6.28.1-aarch64-apple-darwin.tar.gz"
      sha256 "c9252b1e665900c2b48050296e73c880adb7479201125d1f990aff486036b5cc"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.1/greenbelay-6.28.1-x86_64-apple-darwin.tar.gz"
      sha256 "77fe8435ea70f4c57c38c521d4ea1fbfbe40c7781a45511196c21be5b08093e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.1/greenbelay-6.28.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "153bafe4352712bf9c32485a3345aefc43a132c5a73c43aa0453858f15e75238"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.28.1/greenbelay-6.28.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbca867e544e753ddd3fe2b01a6399f0651216d396f0a529f1d33fe041fcf88f"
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
