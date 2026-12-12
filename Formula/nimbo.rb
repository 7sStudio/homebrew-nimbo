class Nimbo < Formula
  desc "Local full-stack JavaScript & TypeScript notebook with Live Agent, SQL, and App Mode"
  homepage "https://github.com/7sStudio/nimbo"
  url "https://github.com/7sStudio/nimbo/releases/download/v0.5.2/nimbo-0.5.2.tgz"
  sha256 "579916709b064dd5f9113fdf22584cf7493c468d43c8c64fbb16e5e273c23bd4"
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
