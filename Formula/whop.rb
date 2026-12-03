class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.3.0/whop-darwin-arm64.gz"
      sha256 "f7b37328e67b590dc1d9aff0ffaafeab8260862ec520155679efaa5b00268edc"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.3.0/whop-darwin-x64.gz"
      sha256 "43bd5fa50d4a316adca699988c5d2a460fec7f26d7c65324ba7c8d82865d62a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.3.0/whop-linux-arm64-glibc.gz"
      sha256 "83bc67bb7ca70fa9fc6730f2ad4c5ce738186cbd7c281f96f0038361cb6b58ed"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.3.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "5f532ea082915cece87ee48cb5c523947e0a6d36fc408a8bd7242c3cb8e06b49"
    end
  end

  # Homebrew gunzips the download to whop-<target> and keeps the cached file's
  # non-executable mode.
  def install
    bin.install Dir["whop-*"].first => "whop"
    chmod 0755, bin/"whop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whop --version")
  end
end
