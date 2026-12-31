class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.9.0/whop-darwin-arm64.gz"
      sha256 "82f581e09562be88670a8a96c19a5315ced49cb36a4e4cb9d1ae034cc2ab7e47"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.9.0/whop-darwin-x64.gz"
      sha256 "a53f8ed4cee646e898e9f7cc06ff326fbec5930a5f278a78d541f9341e6d78e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.9.0/whop-linux-arm64-glibc.gz"
      sha256 "69d6a76ebdf6da8a4530dfa0259c45162aa8dda71b812c36da76ea1bfcebb910"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.9.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "4d2ae837371993540d58d920348bc422a2d344223c6d03dce556d82e6d98d6c5"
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
