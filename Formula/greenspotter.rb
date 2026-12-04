class Greenspotter < Formula
  desc "Checks a tree against the decided code rules a linter matches exactly, and marks candidate lines for reviewers (ADR-0044)"
  homepage "https://github.com/greenharness/greenspotter"
  version "0.22.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.1/greenspotter-0.22.1-aarch64-apple-darwin.tar.gz"
      sha256 "c25349a72562ab6dcb1ee7713705eb7e9f789dc29595b645c5e73be24b45c0df"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.1/greenspotter-0.22.1-x86_64-apple-darwin.tar.gz"
      sha256 "802b65e464f594cc10dbb0dd672c552442d436d7cd48a90ab4292117810765a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.1/greenspotter-0.22.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d87d314a9564596fb0a5fa74654e75995b491837b72c5a1d0bdb9589eda3d3bf"
    end
    on_intel do
      url "https://github.com/greenharness/greenspotter/releases/download/v0.22.1/greenspotter-0.22.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d41aaa2fe2b442d1a282784476924e2f8c74e6ad4c08d348927deb36403442f"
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
