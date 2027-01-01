require "json"
require "rubygems"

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
exit if original == formula
abort "Checksums changed for v#{current}" if current == version
File.write(path, formula)
puts "knurl: update to v#{version}"
