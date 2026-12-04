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
  version "6.23.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.1/greenbelay-6.23.1-aarch64-apple-darwin.tar.gz"
      sha256 "15ff54cf2542710322836a84398901b67914639bd147e09af9bf9260e8edf046"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.1/greenbelay-6.23.1-x86_64-apple-darwin.tar.gz"
      sha256 "1b25035905cc9cad6ea9c1a26f42c2916a557aa2453e1e92d3cffb0b396ae54b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.1/greenbelay-6.23.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "880bacf54ac0a8b8c7ea70d451b2c6d2ebef4d2665db2d1680aeb6157299d11b"
    else
      url "https://github.com/greenharness/greenbelay/releases/download/v6.23.1/greenbelay-6.23.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5cca3417bd63cdd11584f1170634dc2fe920af400047e8d5cdc6cc16c85c444"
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
