class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.6.0/whop-darwin-arm64.gz"
      sha256 "039f0b11e3241ab6ce69193895dba13f1372ba098e132b04056ca2032231b232"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.6.0/whop-darwin-x64.gz"
      sha256 "7a8a43eb0ca319f15f18b90efb60b76fcb284628a5426c9430824ba8413edef8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.6.0/whop-linux-arm64-glibc.gz"
      sha256 "bddb90758866f54e97e277861baf37289025bd9f71f064336fb4ee6d85ac3c56"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.6.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "59cc972f3760bcd4da531fef5c041a1bcd9d973b50c3f99d69adfd3fb9048218"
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
