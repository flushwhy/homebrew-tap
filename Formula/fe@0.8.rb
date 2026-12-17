class FeAT08 < Formula
  desc "CLI tool for managing and releasing projects (0.8 maintenance line)"
  homepage "https://github.com/flushwhy/fe"
  version "0.8.8"

  keg_only :versioned_formula
  url "https://github.com/flushwhy/fe/releases/download/v0.8.8/fe-macos-amd64"
  sha256 "acdc01a26cc2517488a94b3b357aa18de582aeb5a221789bf149435bfbd2203c"

  on_arm do
    url "https://github.com/flushwhy/fe/releases/download/v0.8.8/fe-macos-arm64"
    sha256 "2a23f7273aa2814083bb8f23ec303b96b6e73ec79b3401e65cef01480f159105"
  end

  def install
    bin.install Dir["fe-macos-*"].first => "fe"
  end

  test do
    assert_match "fe", shell_output("#{bin}/fe --help")
  end
end
