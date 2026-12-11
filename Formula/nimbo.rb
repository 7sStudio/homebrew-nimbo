class Nimbo < Formula
  desc "Local full-stack JavaScript & TypeScript notebook with Live Agent, SQL, and App Mode"
  homepage "https://github.com/7sStudio/nimbo"
  url "https://github.com/7sStudio/nimbo/releases/download/v0.4.3/nimbo-0.4.3.tgz"
  sha256 "a1116ad9c59e067e1ef09223cad819fb4d3f336a069428ca62cb31f0d202c7cc"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nimbo --version")
  end
end
