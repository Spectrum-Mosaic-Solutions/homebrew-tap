# Made by apps/cli/homebrew.js in the Fupi repo. Do not edit by hand.
class Fupi < Formula
  desc "Make and manage Fupi short links and QR codes from the terminal"
  homepage "https://fupi.to"
  url "https://registry.npmjs.org/@spectrummosaic/fupi/-/fupi-1.3.0.tgz"
  sha256 "b828c2b8f76c0f62269bc0846771958ef055b925d86b23c5af606da56d6f07f5"
  license "MIT"

  bottle do
    root_url "https://github.com/Spectrum-Mosaic-Solutions/homebrew-tap/releases/download/fupi-1.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f3d96c825bffa3eaf4145a12ddc24f151dfbc6bfc40c639eac2c9043416f0ab5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "21d5059ac93caa184d5f43e7f4dac7b0982e37101b490d6fc4566cf06347f70a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3dc76278b5a7fc71abe4271fbf6450f27d8be654ef8f995fc35192508ef41b8d"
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
