cask "morningside" do
  version "0.0.4"
  sha256 "9411e852a53b653db6470bd600e96cc042ac9b17a943d0ea1fb7d009f24ba307"

  url "https://github.com/newssourcecrawler/morningside-macos/archive/refs/tags/v#{version}.tar.gz"
  name "Morningside macOS Free"
  desc "Local computation with user-controlled retention"
  homepage "https://github.com/newssourcecrawler/morningside-macos"

  depends_on :macos
  depends_on arch: :arm64

  binary "morningside-macos-#{version}/bin/morningside_seatbelt",
         target: "morningside"
  binary "morningside-macos-#{version}/bin/turtle",
         target: "morningside-turtle"

  caveats <<~EOS
    Free for personal and commercial use.
    Use trusted tools only.
    Verified on macOS 27.2.1.
    Ad hoc signed and not notarized by Apple.
    See the project README for usage and limitations.
  EOS
end
