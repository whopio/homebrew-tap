class Whop < Formula
  desc "Build and manage Whop apps from your terminal"
  homepage "https://whop.com/developers/"
  version "1.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.7.0/whop-darwin-arm64.gz"
      sha256 "4b1d86ba52eabd9a4060ac80dbaa2ae91b8ecb537a3ef19b3f95e684a0eefbfa"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.7.0/whop-darwin-x64.gz"
      sha256 "1a5d50a7bd31a4bc30a983b27ced1c352657c63968d39847ceadb7508dcc5d83"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.7.0/whop-linux-arm64-glibc.gz"
      sha256 "520876eb37646bbfb96779de09e6605251a95057364ae435fb97d7dc21ca480e"
    else
      url "https://github.com/whopio/whop-public-cli/releases/download/v1.7.0/whop-linux-x64-glibc-baseline.gz"
      sha256 "7173028d58961a4cec7d8f9b3707dfee1299edb1142f2f9d64bd64b6a78b65a3"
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
