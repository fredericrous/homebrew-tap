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
  version "6.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.25.0/greenbelay-6.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "d950d3ae656f1e6b7f37b2f4876b4a71bf2ac32f53b4214c2dfdfa6a82ed468d"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.25.0/greenbelay-6.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "834d95b18ebafedf536263e767497d107cb9bde89dd7407ca2b38c069c97dd13"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.25.0/greenbelay-6.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78c6c90a8e6c632a1f25fc49821a4a4bf05491fe252027427769462ea2bf36b5"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.25.0/greenbelay-6.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a430371b03c944da81909e464d054773b3448fd997f83a3d8610a21c2fb2633"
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
