class Knurl < Formula
  desc "Manage AU05 keypads, MX Master 4 mice and Elgato Key Lights"
  homepage "https://github.com/nicknisi/knurl"
  version "0.4.0"
  revision 1

  if OS.mac?
    url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-darwin-arm64.tar.gz"
    sha256 "a79d04ce392595fa76a5dde3aa9985bb241b837463f4e287664b51a3d1a4c962"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-arm64.tar.gz"
      sha256 "895efbc02d5b821c4766d23ee9bda99875d794967f84f413a461f78e7681b0ae"
    else
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-x86_64.tar.gz"
      sha256 "44a861d0d02980952feb317221e99b73ba5977502958d780eb3c0fd23b462b7a"
    end
  end

  def install
    if OS.mac?
      app = libexec/"Knurl.app"
      tools = app/"Contents/MacOS"
      tools.install "knurl", "knurl-gui", "knurl-camera" => "KnurlDesktop"
      (app/"Contents/Info.plist").write <<~PLIST
        <?xml version="1.0" encoding="UTF-8"?>
        <plist version="1.0"><dict>
          <key>CFBundleName</key><string>Knurl</string>
          <key>CFBundleIdentifier</key><string>com.github.nicknisi.knurl.desktop</string>
          <key>CFBundleExecutable</key><string>KnurlDesktop</string>
          <key>CFBundlePackageType</key><string>APPL</string>
          <key>CFBundleShortVersionString</key><string>#{version}</string>
          <key>CFBundleVersion</key><string>#{version}</string>
          <key>LSUIElement</key><true/>
          <key>LSMinimumSystemVersion</key><string>15.0</string>
        </dict></plist>
      PLIST
      system "/usr/bin/codesign", "--force", "--sign", "-", app
    else
      tools = libexec
      tools.install "knurl", "knurl-gui", "knurl-camera", "knurl-tray", "lib"
    end
    bin.install_symlink tools/"knurl", tools/"knurl-gui"
    pkgshare.install "example.json"
  end

  def caveats
    return "" unless OS.mac?

    <<~EOS
      Start the menu bar with `knurl desktop`. Open settings with `knurl-gui`.
      The virtual camera extension requires the separately signed build of Knurl.
    EOS
  end

  test do
    assert_equal "knurl #{version}", shell_output("#{bin}/knurl --version").strip
    system bin/"knurl", "check", pkgshare/"example.json"
    assert_predicate bin/"knurl-gui", :executable?
    if OS.mac?
      assert_predicate (bin/"knurl").realpath.dirname/"KnurlDesktop", :executable?
      system "/usr/bin/codesign", "--verify", "--deep", "--strict", libexec/"Knurl.app"
    else
      assert_predicate libexec/"knurl-tray", :executable?
    end
  end
end
