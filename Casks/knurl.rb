cask "knurl" do
  version "0.11.1"
  sha256 "2f09913b01aa22536436ed6acb0b3fb5e204ab22e31924166489b6b6a827abe4"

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
