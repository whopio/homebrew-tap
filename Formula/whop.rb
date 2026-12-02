class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.2.0/whop-darwin-arm64.gz"
      sha256 "964d9954def60c6e292ef81340c7e33b95c38ee0141545d8ab7ef4da8f23cbd2"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.2.0/whop-darwin-x64.gz"
      sha256 "1e78898af92bb29619982a73bad5d26b00d4c60cef8ef3f1bbea935a338efe59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.2.0/whop-linux-arm64-glibc.gz"
      sha256 "3e860d35cc0579da2a93b91c40351efa8fa4b51a1762f17de1ea632a20ed2d27"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.2.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "9bae15185ec93fb0d56d4db44a971c8587386f44c335e0dcf5afcc5efdf0d09b"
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
