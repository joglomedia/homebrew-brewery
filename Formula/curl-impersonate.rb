class CurlImpersonate < Formula
  desc "Curl build that impersonates browser TLS/HTTP fingerprints"
  homepage "https://github.com/lexiforest/curl-impersonate"
  license "MIT"

  depends_on "ca-certificates"

  on_macos do
    on_arm do
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.arm64-macos.tar.gz"
      sha256 "9ee558d645486781105c97195bb261540339f40b2275fdb416b29718f537f6ee"
    end
    on_intel do
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.x86_64-macos.tar.gz"
      sha256 "02d96d9a5ffd6f0a62431a9a69add5183a640eb90405064f8eb85f9f534cb5c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.aarch64-linux-gnu.tar.gz"
      sha256 "edcb1cb8d218a7ed64bd23d6b769e6a1102d4bc8c15d6afac5b946261e0a339c"
    end
    on_intel do
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.x86_64-linux-gnu.tar.gz"
      sha256 "e188d0f777afe0f084371d51363fc5afa75d4131855b4cd465ff2ac5712829c3"
    end
  end

  def install
    bin.install Dir["curl*"]
  end

  test do
    version = shell_output("#{bin}/curl-impersonate --version")

    assert_match "curl", version
    assert_match "BoringSSL", version
    assert_match "brotli", version
    assert_match "nghttp2", version
  end
end
