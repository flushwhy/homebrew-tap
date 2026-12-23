class FeAT09 < Formula
  desc "CLI tool for managing and releasing projects (0.9 maintenance line)"
  homepage "https://github.com/flushwhy/fe"
  version "0.9.2"

  keg_only :versioned_formula
  url "https://github.com/flushwhy/fe/releases/download/v0.9.2/fe-macos-amd64"
  sha256 "cb7a01535dd107a8e752bbaabe3ca3e5139b96ad15833619e2cad13b7339e78b"

  on_arm do
    url "https://github.com/flushwhy/fe/releases/download/v0.9.2/fe-macos-arm64"
    sha256 "3d9590375e824fa0fbbe4f43612d60cc42c5f4c0ce5d6f68e5a67c3074e10ee5"
  end

  def install
    bin.install Dir["fe-macos-*"].first => "fe"
  end

  test do
    assert_match "fe", shell_output("#{bin}/fe --help")
  end
end
