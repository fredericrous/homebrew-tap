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
  version "6.29.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.29.0/greenbelay-6.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "868b6306aac3b8046c3c67f0ab847aeacbcf45d5bb5ecffaa75ecb2239ef40de"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.29.0/greenbelay-6.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "344a3162d8c52414d46ce63189b42f36991df453b639607038053c2489ed71bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.29.0/greenbelay-6.29.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4a182fab1b10e1ce83cb05150964fb950a003579ae8b163b70acfa140c0e6bb"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.29.0/greenbelay-6.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76bce2c98a22204e2c75cd94533935ea140b63a4e42a282bbd5c939123c07e46"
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
