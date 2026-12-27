class McpSafeproxy < Formula
  desc "Zero-dependency MCP firewall, secret redactor, policy & audit proxy"
  homepage "https://github.com/LexKurion/mcp-safeproxy"
  url "https://github.com/LexKurion/mcp-safeproxy/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "952ac526ea79e0d351959f21068c2fdbedea6b34b102f586068cbb0c3bf4ea86"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/mcp-safeproxy.ts" => "mcp-safeproxy" if File.exist?(libexec/"bin/mcp-safeproxy.ts")
    if File.exist?(libexec/"dist/bin/mcp-safeproxy.js")
      bin.install_symlink libexec/"dist/bin/mcp-safeproxy.js" => "mcp-safeproxy"
    end
  end

  test do
    system bin/"mcp-safeproxy", "--help"
  end
end
