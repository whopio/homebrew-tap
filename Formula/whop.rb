class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.5.0/whop-darwin-arm64.gz"
      sha256 "8eedb03665160a458af0acbc6f7a286b63d3ff81487bde3bf0fc4cb2095e73be"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.5.0/whop-darwin-x64.gz"
      sha256 "ef16a7911f0352fe961a5c72894fb5491fe1d50c911281b21c0d50b7eb942d1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.5.0/whop-linux-arm64-glibc.gz"
      sha256 "de0c304ab8fe19e02feabd538f58bb9c93f96d4a7baf5c51fd2782123b990166"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.5.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "2d2bb6b1ebf6ece15cbe98c6a74693dd0f4e789aba35207a4eca2d8363958dc3"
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
