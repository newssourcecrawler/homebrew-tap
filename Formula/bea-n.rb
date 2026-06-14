class BeaN < Formula
  desc "Local path, message, and device failure evidence case former"
  homepage "https://github.com/newssourcecrawler/bea-n"
  url "https://github.com/newssourcecrawler/bea-n/releases/download/v2026.1.0/bea-n-2026.1.0-macos-arm64.tar.gz"
  sha256 "9511bf062e745f00889813f69b3bf7cbcfabbc37dd0c9aee7e3482fc02768da7"
  license :cannot_represent

  def install
    bin.install "bea-n"
  end

  test do
    output = pipe_output("#{bin}/bea-n read auto --format json", "TLS handshake failed: certificate verify failed: unknown CA")
    assert_match "\"family\":\"tls\"", output
    assert_match "\"layer\":\"tls_handshake\"", output
  end
end
