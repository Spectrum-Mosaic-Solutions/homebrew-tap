# Made by apps/cli/homebrew.js in the Fupi repo. Do not edit by hand.
class Fupi < Formula
  desc "Make and manage Fupi short links and QR codes from the terminal"
  homepage "https://fupi.to"
  url "https://registry.npmjs.org/@spectrummosaic/fupi/-/fupi-1.2.0.tgz"
  sha256 "29857e7ec33bd7e933cfd55f9194ab157c832154836c3bf7733a7ae4d7b0651b"
  license "MIT"

  bottle do
    root_url "https://github.com/Spectrum-Mosaic-Solutions/homebrew-tap/releases/download/fupi-1.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "260126fff57cf3d2ae07a05a65fc7883b31d3f21415e4408c25b907356e06baa"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0d6c7178caeeed91edd091274d66bde27f0ff9ea3c97300d7d57b345092c3d58"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "81fe4d0a20c2d85fd02e411a09e3b3543ddb9d366d9225a276c614d1af13c40d"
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
