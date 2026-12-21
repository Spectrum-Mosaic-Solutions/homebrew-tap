# Made by apps/cli/homebrew.js in the Fupi repo. Do not edit by hand.
class Fupi < Formula
  desc "Make and manage Fupi short links and QR codes from the terminal"
  homepage "https://fupi.to"
  url "https://registry.npmjs.org/@spectrummosaic/fupi/-/fupi-1.0.1.tgz"
  sha256 "105a33ad38a0f6622735cf35807448d43d244702052bc3c3c6acf18811b93f72"
  license "MIT"

  bottle do
    root_url "https://github.com/Spectrum-Mosaic-Solutions/homebrew-tap/releases/download/fupi-1.0.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c3c2962af2818831c3252834e26e3f08fe4e9aced142e58e0f01284d4a219f13"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9c9fb89731e31c259335ebc8cfb8c236d2903404c136f82b6cd93ae737952d0a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e121edc013eea62871c38c1508adb48d6246c39da06224afd718e1c874ecb41c"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
    generate_completions_from_executable(bin/"fupi", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fupi --version")
    ENV["FUPI_CONFIG_DIR"] = testpath
    assert_match "not signed in", shell_output("#{bin}/fupi whoami 2>&1", 3)
  end
end
