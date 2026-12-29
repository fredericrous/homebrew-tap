class Greenspotter < Formula
  desc "Checks a tree against the decided code rules a linter matches exactly, and marks candidate lines for reviewers (ADR-0044)"
  homepage "https://github.com/greenharness/greenspotter"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.27.0/greenspotter-0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "8efff0966473e068ce7db60b65701ed3f71c8ea43117360100ef16b9ccee091e"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.27.0/greenspotter-0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "0aa7aa3551bd471d3e76d4b513702f5bb09913e726f8b233724e293d29f5d883"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.27.0/greenspotter-0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4eef19e83d410e219bd36099d26b57d0664c3df1972fc80675dd9645a510c443"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.27.0/greenspotter-0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50a0b0421456dbd63c58c402c83d55169fea0b9f52bba77e29898a2d5da7d7ab"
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
