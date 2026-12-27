class Mcptrim < Formula
  desc "Audit MCP startup token tax and sync configs across AI clients"
  homepage "https://github.com/LexKurion/mcptrim"
  url "https://github.com/LexKurion/mcptrim/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "4f7686ba64e160f3ed74e04c52113be9eb16d6d1dff2db8ed2fd28490888b3b7"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    if File.exist?(libexec/"bin/mcptrim.ts")
      chmod 0755, libexec/"bin/mcptrim.ts"
      bin.install_symlink libexec/"bin/mcptrim.ts" => "mcptrim"
    end
    if File.exist?(libexec/"dist/bin/mcptrim.js")
      bin.install_symlink libexec/"dist/bin/mcptrim.js" => "mcptrim"
    end
  end

  test do
    system bin/"mcptrim", "--help"
  end
end
