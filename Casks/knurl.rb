cask "knurl" do
  version "0.11.0"
  sha256 "094b5da4cc95a4473972683dd8cc35bb0fa6b2e64e409c36d30e54c30e1fde17"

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
