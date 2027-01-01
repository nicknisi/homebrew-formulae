class Knurl < Formula
  desc "Manage AU05 keypads, MX Master 4 mice and Elgato Key Lights"
  homepage "https://github.com/nicknisi/knurl"
  version "0.2.0"

  on_macos do
    url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-darwin-arm64.tar.gz"
    sha256 "848c6df14b4fb66dcfb15d0b794816b06a18b02ca5b0969d7a72c22334ead163"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-arm64.tar.gz"
      sha256 "bb8bc2a397b4f4a289644c8e5136399a4826c27a195039e3d37b663e509596aa"
    else
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-x86_64.tar.gz"
      sha256 "2e79d7a8e3cd5b14f23b50cbdcfd90feca0ec8717c2bdabef615d3672f264e49"
    end
  end

  def install
    libexec.install "knurl", "knurl-gui"
    libexec.install "knurl-camera" if File.exist?("knurl-camera")
    libexec.install "knurl-tray" if File.exist?("knurl-tray")
    libexec.install "lib" if OS.linux?
    bin.install_symlink libexec/"knurl", libexec/"knurl-gui"
    pkgshare.install "example.json"
  end

  test do
    assert_equal "knurl #{version}", shell_output("#{bin}/knurl --version").strip
    system bin/"knurl", "check", pkgshare/"example.json"
    assert_predicate bin/"knurl-gui", :executable?
  end
end
