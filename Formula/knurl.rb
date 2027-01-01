class Knurl < Formula
  desc "Manage AU05 keypads, MX Master 4 mice and Elgato Key Lights"
  homepage "https://github.com/nicknisi/knurl"
  version "0.5.0"

  if OS.mac?
    url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-darwin-arm64.tar.gz"
    sha256 "f13f085efe82bfc8d9b3ecff7242cf66ad0ce466c70cfd3f1641e1cd5fd62a58"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-arm64.tar.gz"
      sha256 "0ebbb03a7aa9bc2d84b0e7e69951b0dca47e07b2f5efaa74975d568c427f9731"
    else
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-x86_64.tar.gz"
      sha256 "b3ef7a57a373cc88053210227c4fd10db7d3fd7a3e33c3d2e30815b535843eb7"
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
