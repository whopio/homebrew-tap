class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.1.0/whop-darwin-arm64.gz"
      sha256 "f3dca853f627b5c32454b39434c607465abff425a4026fe852f280f8ed9b8247"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.1.0/whop-darwin-x64.gz"
      sha256 "acccb64aec004b49bb252eab0540c5cc7061334c3902bd5821936f75948e6b29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.1.0/whop-linux-arm64-glibc.gz"
      sha256 "7ef45f1fedb794c14fd25859a7663cb0f95cb49a5d9c0f37bfa4868da8624a8c"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.1.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "ca7514aaa3d8d901df78869fe19f6932e7712606c6daed2bf0a3dbb6257f929e"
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
