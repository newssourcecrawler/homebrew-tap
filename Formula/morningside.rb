class Morningside < Formula
  desc "Local computation with user-controlled retention"
  homepage "https://github.com/newssourcecrawler/morningside-macos"
  url "https://github.com/newssourcecrawler/morningside-macos/archive/refs/tags/v0.0.4.tar.gz"
  version "0.0.4"
  sha256 "9411e852a53b653db6470bd600e96cc042ac9b17a943d0ea1fb7d009f24ba307"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/morningside_seatbelt" => "morningside"
    bin.install "bin/turtle" => "morningside-turtle"

    doc.install "README.md",
                "LICENSE-SOURCE.txt",
                "LICENSE-BINARY.txt",
                "LICENSE-APACHE-2.0.txt",
                "THIRD-PARTY-NOTICES.txt",
                "RUST-LIBRARY-NOTICES.html"
  end

  def caveats
    <<~EOS
      Free for personal and commercial use.
      Use trusted tools only.
      Verified on macOS 27.2.1.
      Ad hoc signed and not notarized by Apple.
    EOS
  end

  test do
    assert_match "morningside_seatbelt work",
                 shell_output("#{bin}/morningside --help")
  end
end
