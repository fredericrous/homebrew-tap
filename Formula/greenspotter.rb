class Greenspotter < Formula
  desc "Checks a tree against the decided code rules a linter matches exactly, and marks candidate lines for reviewers (ADR-0044)"
  homepage "https://github.com/greenharness/greenspotter"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.26.0/greenspotter-0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "f2a8fe9f3aa0844105c805a450b3c664b87eb70261f4f4fb80e4f09e61775546"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.26.0/greenspotter-0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "4f5c5711f6c20e9d88851452e5e338b9d8866a9546303219665e1bbe5df6a39c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.26.0/greenspotter-0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d6a5eb3eaa577667955f1cfcac68f1e9e0edc0d3c7fbea6930ad9d8f775be46"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.26.0/greenspotter-0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe87f42c5cf7fd20bfe4d39ed0443dbfa37135bf0e39f31ab80b7cf68ab107ef"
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
