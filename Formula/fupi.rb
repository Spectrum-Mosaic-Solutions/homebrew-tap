# Made by apps/cli/homebrew.js in the Fupi repo. Do not edit by hand.
class Fupi < Formula
  desc "Make and manage Fupi short links and QR codes from the terminal"
  homepage "https://fupi.to"
  url "https://registry.npmjs.org/@spectrummosaic/fupi/-/fupi-1.1.0.tgz"
  sha256 "2f384677ae69c43a209e3c2751bd6fba25c2aef83b53e9afe866443cb755fe1c"
  license "MIT"

  bottle do
    root_url "https://github.com/Spectrum-Mosaic-Solutions/homebrew-tap/releases/download/fupi-1.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "823656829f9d9362ae2af203bead8836f1b027a26f33ea62a4b0999a05969f37"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "cdf7a96ab1b4e58e829a421c29b7e31ce4ec21953d747593c4c9aad8beafbe84"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4bb56a4f1b6fa373c00992c3d3a894e3a22e0dc8c135a76f7a35a33107248c32"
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
