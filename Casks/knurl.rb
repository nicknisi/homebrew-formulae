cask "knurl" do
  version "0.6.0"
  sha256 "f58b1c921e005f56acfdda7048b5fde45002738919d87b3a1953028605fd5ca5"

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
