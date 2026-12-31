class Knurl < Formula
  desc "Manage AU05 keypads, MX Master 4 mice and Elgato Key Lights"
  homepage "https://github.com/nicknisi/knurl"
  version "0.1.0"

  on_macos do
    url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-darwin-arm64.tar.gz"
    sha256 "94c7f064e6a99d6fe447bf3c92b6fc83436b295e883946261d43a85ea799457a"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-arm64.tar.gz"
      sha256 "3ae82475b265acca1d21f3809fb81e6db691e46dac29c627982b978aaaefaef8"
    else
      url "https://github.com/nicknisi/knurl/releases/download/v#{version}/knurl-linux-x86_64.tar.gz"
      sha256 "42d735b2a81d31468dfbfbd489471dddc2b1ba9bea7c1f6aead496ac6a7c97ff"
    end
  end

  def install
    libexec.install "knurl", "knurl-gui"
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
