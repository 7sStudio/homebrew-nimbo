class Nimbo < Formula
  desc "Local full-stack JavaScript & TypeScript notebook with Live Agent, SQL, and App Mode"
  homepage "https://github.com/7sStudio/nimbo"
  url "https://github.com/7sStudio/nimbo/releases/download/v0.8.1/nimbo-0.8.1.tgz"
  sha256 "94b715f97f8e93b3bf009a353b74bf97ebc59707c2acf558fe6e87dd8788e267"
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
