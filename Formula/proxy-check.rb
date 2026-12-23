class ProxyCheck < Formula
  desc "Zero-dependency CLI & MCP server for proxy, residential IP & AI unlock checks"
  homepage "https://www.anbolink.com/tools/proxy-check-cli"
  url "https://registry.npmjs.org/@anbowork/proxy-check-cli/-/proxy-check-cli-0.4.5.tgz"
  sha256 "07b6bfa10c12f5404165b44dbc6b98dd613418198a0ddb007ff433be207034e0"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/proxy-check --version")
  end
end
