cask "knurl" do
  version "0.7.0"
  sha256 "d98c592279e056599f42b9cd13929bf42393137a63f1dc229c0d4e019308a346"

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
