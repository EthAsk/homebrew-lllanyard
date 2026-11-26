class Lllanyard < Formula
  desc "Keep API keys out of AI agents"
  homepage "https://lllanyard.app"
  url "https://registry.npmjs.org/@lllanyard/cli/-/cli-1.1.0.tgz"
  sha256 "18f4a52b5282b56937de6a552d125a6c4bea00664acab768268a08868d5c6700"
  license "BUSL-1.1"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lllanyard --version")
  end
end
