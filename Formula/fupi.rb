# Made by apps/cli/homebrew.js in the Fupi repo. Do not edit by hand.
class Fupi < Formula
  desc "Make and manage Fupi short links and QR codes from the terminal"
  homepage "https://fupi.to"
  url "https://registry.npmjs.org/@spectrummosaic/fupi/-/fupi-1.2.0.tgz"
  sha256 "29857e7ec33bd7e933cfd55f9194ab157c832154836c3bf7733a7ae4d7b0651b"
  license "MIT"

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
