require "json"
require "rubygems"
require "fileutils"

release = JSON.parse($stdin.read)
abort "Expected a published stable release" if release.fetch("draft") || release.fetch("prerelease")
version = release.fetch("tag_name")[/\Av(\d+\.\d+\.\d+)\z/, 1] or abort "Invalid tag"
assets = release.fetch("assets").to_h { |asset| [asset.fetch("name"), asset] }
path = "Formula/knurl.rb"
original = File.read(path)
current = original[/^  version "([^"]+)"/, 1] or abort "Missing formula version"
abort "Refusing a downgrade" if Gem::Version.new(version) < Gem::Version.new(current)
formula = original.sub(%(version "#{current}"), %(version "#{version}"))
formula.sub!(/^  revision \d+\n/, "") if current != version
%w[darwin-arm64 linux-arm64 linux-x86_64].each do |target|
  name = "knurl-#{target}.tar.gz"
  asset = assets.fetch(name)
  digest = asset.fetch("digest").to_s[/\Asha256:([0-9a-f]{64})\z/, 1]
  abort "Invalid asset #{name}" unless asset.fetch("state") == "uploaded" && digest
  formula.sub!(/(#{Regexp.escape(name)}"\n +sha256 ")[0-9a-f]{64}"/) { "#{$1}#{digest}\"" } or abort "Missing #{name}"
end
abort "Checksums changed for v#{current}" if current == version && original != formula

# Unsigned CLI releases must not publish or advance an unusable camera cask.
cask_path = "Casks/knurl.rb"
previous = File.read(cask_path) if File.exist?(cask_path)
cask = previous
if (app = assets["Knurl.app.zip"])
  hash = app.fetch("digest").to_s[/\Asha256:([0-9a-f]{64})\z/, 1]
  abort "Invalid app archive" unless app.fetch("state") == "uploaded" && hash
  cask = File.read(".github/knurl-cask.rb.in").sub("@VERSION@", version).sub("@SHA256@", hash)
  if previous
    prior = previous[/^  version "([^"]+)"/, 1] or abort "Missing cask version"
    abort "Refusing cask downgrade" if Gem::Version.new(prior) > Gem::Version.new(version)
    abort "App checksum changed for v#{prior}" if prior == version && !previous.include?(%(sha256 "#{hash}"))
  end
end
exit if original == formula && previous == cask
File.write(path, formula) if original != formula
if previous != cask
  FileUtils.mkdir_p("Casks")
  File.write(cask_path, cask)
end
puts "knurl: update to v#{version}"
