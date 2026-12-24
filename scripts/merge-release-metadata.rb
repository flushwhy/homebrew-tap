#!/usr/bin/env ruby
# Merge one repo's releases into the shared index.
require "json"

index_path, incoming_path, repo_name = ARGV
abort "Usage: merge-release-metadata.rb INDEX INCOMING REPO" unless repo_name

def release_repo(release)
  match = release.fetch("html_url").match(%r{github\.com/flushwhy/([^/]+)/releases/})
  abort "Cannot read repo from #{release["html_url"]}" unless match
  match[1]
end

def sort_keys(value)
  case value
  when Hash
    value.keys.sort.each_with_object({}) do |key, result|
      result[key] = sort_keys(value[key])
    end
  when Array
    value.map { |item| sort_keys(item) }
  else
    value
  end
end

existing = JSON.parse(File.read(index_path))
incoming = JSON.parse(File.read(incoming_path))
incoming = [incoming] unless incoming.is_a?(Array)

unless incoming.all? { |release| release_repo(release) == repo_name }
  abort "Incoming data contains a repo other than #{repo_name}"
end

# Keep every other repo's releases.
merged = existing.reject { |release| release_repo(release) == repo_name } + incoming
merged.sort_by! { |release| [release_repo(release), release.fetch("tag_name")] }

File.write(index_path, JSON.pretty_generate(sort_keys(merged)) + "\n")
puts "Merged #{incoming.length} #{repo_name} releases; total: #{merged.length}"
