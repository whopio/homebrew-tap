class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.4.0/whop-darwin-arm64.gz"
      sha256 "10e7ae7cd1a2606de51fb0307040569a28e683dab1fd900f87fd6708514a028c"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.4.0/whop-darwin-x64.gz"
      sha256 "79d29cf960f856306c2a1e6dcd704eb239099ca160fb1e4cb42ffc20f00639f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.4.0/whop-linux-arm64-glibc.gz"
      sha256 "d8ab70c34d368522f8aa4a42546a194e4ab15f81193e150617500348e1e0bbd9"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.4.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "f72254ffd1ae8536cd103a024645b50c2d42a383154ad642b9d31f638a1e3fc6"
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
