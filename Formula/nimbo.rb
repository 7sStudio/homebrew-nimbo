class Nimbo < Formula
  desc "Local full-stack JavaScript & TypeScript notebook with Live Agent, SQL, and App Mode"
  homepage "https://github.com/7sStudio/nimbo"
  url "https://github.com/7sStudio/nimbo/releases/download/v0.4.1/nimbo-0.4.1.tgz"
  sha256 "5a4bf5099bcb3020fe686d24f6d505d185c51ff1674ce45970b3d8a272e82b77"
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
