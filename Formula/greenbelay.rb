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
  version "6.27.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.1/greenbelay-6.27.1-aarch64-apple-darwin.tar.gz"
      sha256 "ee3700a5e5462fa41ff1316bea47b798ed9c9002f1cee92ed37a83000e5f9717"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.1/greenbelay-6.27.1-x86_64-apple-darwin.tar.gz"
      sha256 "b6cf131baeadc3d9b8a6cddd6de43ebdae3e00bd7a4679f75ea2c89ca58ce122"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.1/greenbelay-6.27.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17ea0be95a699df2c88b61da4dea9437e2dbfca7d6ee738287ee6064e1424e81"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.27.1/greenbelay-6.27.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5905d67191c02014d494366188af21abba356ebd0a069807514a147f1342f8d1"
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
