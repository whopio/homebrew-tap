class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.8.0/whop-darwin-arm64.gz"
      sha256 "f8c5f3006620a19a069fb9429ee3bdd336724090cc859d3e7291f73aed2b9b39"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.8.0/whop-darwin-x64.gz"
      sha256 "b57cd9f69d319a4b18cef957074456633734fac50a7e06b62a1480eaf0f8f600"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.8.0/whop-linux-arm64-glibc.gz"
      sha256 "c439adc3385e0f104cc4c8af4b7c996b7d6ea3d147796f7a9714c1e994632567"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.8.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "9d7ade671480936260f7c1784c150a2372a6c3c9c489ac4766b9f5cb7a316011"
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
