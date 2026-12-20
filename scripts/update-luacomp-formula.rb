#!/usr/bin/env ruby
# typed: strict
# frozen_string_literal: true

# Update the Luacomp Homebrew formula from the newest stable GitHub release.
require "json"
require "open3"

LUACOMP_RELEASE_TAG = /\Av?(\d+)\.(\d+)\.(\d+)\z/
ASSET_NAMES = %w[
  luacomp-macos-arm64.zip
  luacomp-linux-arm64.zip
  luacomp-linux.zip
].freeze

releases = JSON.parse(File.read(ARGV.fetch(0)))
releases = [releases] unless releases.is_a?(Array)
stable = releases.reject { |release| release["draft"] || release["prerelease"] }.filter_map do |release|
  match = LUACOMP_RELEASE_TAG.match(release.fetch("tag_name"))
  next unless match

  release.merge("_version_parts" => match.captures.map(&:to_i))
end

abort "No stable Luacomp releases found" if stable.empty?
release = stable.max_by { |item| item.fetch("_version_parts") }
assets = release.fetch("assets").to_h { |asset| [asset.fetch("name"), asset] }

missing = (ASSET_NAMES + ["SHA256SUMS"]) - assets.keys
abort "Release #{release.fetch("tag_name")} is missing assets: #{missing.join(", ")}" unless missing.empty?

sums_url = assets.fetch("SHA256SUMS").fetch("browser_download_url")
checksums_text, status = Open3.capture2("curl", "--fail", "--location", "--silent", "--show-error", sums_url)
abort "Could not download SHA256SUMS from #{sums_url}" unless status.success?
checksums = checksums_text.each_line.filter_map do |line|
  match = /\A([0-9a-f]{64})\s+\*?(.+?)\s*\z/i.match(line)
  [File.basename(match[2]), match[1].downcase] if match
end.to_h

digests = ASSET_NAMES.to_h do |name|
  checksum = checksums[name]
  abort "SHA256SUMS has no checksum for #{name}" unless checksum

  api_digest = assets.fetch(name)["digest"]&.delete_prefix("sha256:")&.downcase
  if api_digest && api_digest != checksum
    abort "SHA-256 mismatch for #{name}: SHA256SUMS=#{checksum}, GitHub API=#{api_digest}"
  end

  [name, checksum]
end

version = release.fetch("tag_name").delete_prefix("v")
base_url = assets.fetch("luacomp-linux.zip").fetch("browser_download_url")
arm_url = assets.fetch("luacomp-linux-arm64.zip").fetch("browser_download_url")
mac_url = assets.fetch("luacomp-macos-arm64.zip").fetch("browser_download_url")

formula = <<~FORMULA
  class Luacomp < Formula
    desc "Native Lua research compiler"
    homepage "https://github.com/flushwhy/luacomp"
    url "#{base_url}"
    version "#{version}"
    sha256 "#{digests.fetch("luacomp-linux.zip")}"
    license "BSD-3-Clause"

    depends_on "llvm"

    on_macos do
      on_arm do
        url "#{mac_url}"
        sha256 "#{digests.fetch("luacomp-macos-arm64.zip")}"
      end
    end

    on_linux do
      on_arm do
        url "#{arm_url}"
        sha256 "#{digests.fetch("luacomp-linux-arm64.zip")}"
      end
    end

    def install
      bin.install "luacomp"
    end

    test do
      assert_match "luacomp", shell_output("\#{bin}/luacomp --help")
    end
  end
FORMULA

File.write("Formula/luacomp.rb", formula)
puts "Updated Formula/luacomp.rb to #{release.fetch("tag_name")}"
