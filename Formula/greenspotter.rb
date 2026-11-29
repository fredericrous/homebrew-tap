class Greenspotter < Formula
  desc "Checks a tree against the decided code rules a linter matches exactly, and marks candidate lines for reviewers (ADR-0044)"
  homepage "https://github.com/greenharness/greenspotter"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.0/greenspotter-0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "d073cb2b8f85785f2b57577a7f26b072b94a7a4d48e1d47a7dc81ebbe16e6f54"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.0/greenspotter-0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "417ea33f2bb0af2eb965028ac71ff503d74596bbd46d624f8722f0ebd5b3af88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.0/greenspotter-0.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d60c3621181ef8365ae7c2c21bf0c85f5ed3d0505e2ee9e7229679480fa9c58f"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.0/greenspotter-0.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a7cbfe4165ea8cf2a8bec1d2c02164098c4ce2ddcd140cf8cb46d297c8cb317"
    end
  end

  def install
    bin.install "greenspotter"
  end

  def caveats
    <<~EOS
      `greenspotter check` and `greenspotter candidates` need ast-grep at the version
      named in AST_GREP_VERSION (0.51.0 at this release). Install it with
      `brew install ast-grep` or from https://github.com/ast-grep/ast-grep/releases.
      This formula does not depend on ast-grep: that dependency can pull in a
      source build of Python.
    EOS
  end

  test do
    assert_match "greenspotter #{version}", shell_output("#{bin}/greenspotter --version")
  end
end
