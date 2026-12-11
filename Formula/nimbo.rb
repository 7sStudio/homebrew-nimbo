class Nimbo < Formula
  desc "Local full-stack JavaScript & TypeScript notebook with Live Agent, SQL, and App Mode"
  homepage "https://github.com/7sStudio/nimbo"
  url "https://github.com/7sStudio/nimbo/releases/download/v0.5.0/nimbo-0.5.0.tgz"
  sha256 "e359abfad1bb8966e186495d27c3719b86cb4a6d779919f7a80fe085c35b1abd"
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
