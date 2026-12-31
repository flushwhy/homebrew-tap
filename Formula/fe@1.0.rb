class FeAT10 < Formula
  desc "CLI tool for managing and releasing projects (1.0 maintenance line)"
  homepage "https://github.com/flushwhy/fe"
  version "1.0.0"

  keg_only :versioned_formula
  url "https://github.com/flushwhy/fe/releases/download/v1.0.0/fe-macos-amd64"
  sha256 "abaaf52a8c50071dbdf32bff312a22f1e8ca23fd30d102cfbd1c0751f33f1277"

  on_arm do
    url "https://github.com/flushwhy/fe/releases/download/v1.0.0/fe-macos-arm64"
    sha256 "8c4dfedf28b9f804d74ae72976cfd99bc392ccf97845dfb436bb046156f6db82"
  end

  def install
    bin.install Dir["fe-macos-*"].first => "fe"
  end

  test do
    assert_match "fe", shell_output("#{bin}/fe --help")
  end
end
