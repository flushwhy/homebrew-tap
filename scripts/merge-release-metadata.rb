#!/usr/bin/env ruby
# Merge one repository's releases into the shared release index.
require "json"

index_path, incoming_path, repo_name = ARGV
abort "Usage: merge-release-metadata.rb INDEX INCOMING REPO" unless repo_name

def release_repo(release)
  match = release.fetch("html_url").match(%r{github\.com/flushwhy/([^/]+)/releases/})
  abort "Cannot read repository from #{release["html_url"]}" unless match
  match[1]
end

existing = JSON.parse(File.read(index_path))
incoming = JSON.parse(File.read(incoming_path))
incoming = [incoming] unless incoming.is_a?(Array)

unless incoming.all? { |release| release_repo(release) == repo_name }
  abort "Incoming release data contains a repository other than #{repo_name}"
end

# Keep every other repository's records.
merged = existing.reject { |release| release_repo(release) == repo_name } + incoming
merged.sort_by! { |release| [release_repo(release), release.fetch("tag_name")] }

File.write(index_path, JSON.pretty_generate(merged) + "\n")
puts "Merged #{incoming.length} #{repo_name} release records; total: #{merged.length}"
