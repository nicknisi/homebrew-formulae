cask "knurl" do
  version "0.9.0"
  sha256 "3c6f815a5e1a8b319ce1682c8362fe993fdf347bcbf12b91592b5f68c8b9eb00"

  url "https://github.com/nicknisi/knurl/releases/download/v#{version}/Knurl.app.zip"
  name "Knurl"
  desc "Menu bar controls for peripherals, lights and a virtual camera"
  homepage "https://github.com/nicknisi/knurl"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Knurl.app"
  binary "#{appdir}/Knurl.app/Contents/MacOS/knurl"
  binary "#{appdir}/Knurl.app/Contents/MacOS/knurl-gui"
end
