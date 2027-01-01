class Knurl < Formula
  desc "Manage AU05 keypads, MX Master 4 mice and Elgato Key Lights"
  homepage "https://github.com/nicknisi/knurl"
  version "0.4.0"

  on_macos do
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
    libexec.install "knurl", "knurl-gui"
    libexec.install "knurl-camera" if File.exist?("knurl-camera")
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
