#!/usr/bin/env ruby
# Check that an update keeps every repository and release record.
require "json"
require "open3"

before_text, status = Open3.capture2("git", "show", "HEAD:release.json")
abort "Could not read release.json from the previous commit" unless status.success?

before = JSON.parse(before_text)
after = JSON.parse(File.read("release.json"))

def counts_by_repo(releases)
  releases.each_with_object(Hash.new(0)) do |release, counts|
    match = release.fetch("html_url").match(%r{github\.com/flushwhy/([^/]+)/releases/})
    abort "Cannot read repository from #{release["html_url"]}" unless match
    counts[match[1]] += 1
  end
end

old_counts = counts_by_repo(before)
new_counts = counts_by_repo(after)

puts "Release records by repository:"
(old_counts.keys | new_counts.keys).sort.each do |repo|
  puts "  #{repo}: #{old_counts[repo]} -> #{new_counts[repo]}"
end
puts "Total: #{before.length} -> #{after.length}"

missing_repos = old_counts.keys - new_counts.keys
abort "Missing repositories: #{missing_repos.join(", ")}" unless missing_repos.empty?
abort "Release record count dropped: #{before.length} -> #{after.length}" if after.length < before.length
puts "Release metadata check passed."
