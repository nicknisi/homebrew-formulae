require "fileutils"
require "json"
require "open3"
require "tmpdir"

Dir.mktmpdir do |dir|
  FileUtils.mkdir_p(["#{dir}/Formula", "#{dir}/.github"])
  FileUtils.cp("Formula/knurl.rb", "#{dir}/Formula/")
  FileUtils.cp(".github/knurl-cask.rb.in", "#{dir}/.github/")
  updater = File.expand_path(".github/update-knurl.rb")
  assets = %w[darwin-arm64 linux-arm64 linux-x86_64].map do |arch|
    {name: "knurl-#{arch}.tar.gz", state: "uploaded", digest: "sha256:#{"a" * 64}"}
  end
  release = {tag_name: "v999.0.0", draft: false, prerelease: false, assets: assets}
  Dir.chdir(dir) do
    sync = -> { Open3.capture3("ruby", updater, stdin_data: JSON.generate(release)) }
    raise unless sync.call.last.success? && !File.exist?("Casks/knurl.rb")
    assets << {name: "Knurl.app.zip", state: "uploaded", digest: "sha256:#{"b" * 64}"}
    raise unless sync.call.last.success?
    saved = File.read("Casks/knurl.rb")
    raise unless saved.include?('version "999.0.0"') && saved.include?("b" * 64)
    output, _, status = sync.call
    raise unless status.success? && output.empty?
    assets.last[:digest] = "sha256:#{"c" * 64}"
    raise if sync.call.last.success?
    raise unless saved == File.read("Casks/knurl.rb")
    assets.pop
    release[:tag_name] = "v999.1.0"
    raise unless sync.call.last.success? && saved == File.read("Casks/knurl.rb")
  end
end
puts "Knurl release and optional cask sync passed"
