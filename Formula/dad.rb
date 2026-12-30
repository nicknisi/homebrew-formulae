class Dad < Formula
  desc "Review GitHub pull requests and local changes in the terminal"
  homepage "https://diff.dad"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicknisi/dad/releases/download/v#{version}/dad-darwin-arm64.tar.gz"
      sha256 "aac10b2dbd3ddf3668211c19b7c2e20bd8e0c9a9514414b128e5f537a9d98618"
    end

    on_intel do
      url "https://github.com/nicknisi/dad/releases/download/v#{version}/dad-darwin-x86_64.tar.gz"
      sha256 "815176d0eb62cfd3d0c817e79d3897cb90eaabc784d8962b68f61df8bf214d0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nicknisi/dad/releases/download/v#{version}/dad-linux-aarch64.tar.gz"
      sha256 "3346e7b54486c7c1f5269195530df057352a63b959e646e29fcff4d2cacb1b0c"
    end

    on_intel do
      url "https://github.com/nicknisi/dad/releases/download/v#{version}/dad-linux-x86_64.tar.gz"
      sha256 "a67ad6342c0ef674cc3733c11fe54ac2e02d70b3314b0f056d552d748fddcb9e"
    end
  end

  def install
    bin.install "dad"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/dad --version").strip
  end
end
