class Mcptrim < Formula
  desc "Audit MCP startup token tax and sync configs across AI clients"
  homepage "https://github.com/LexKurion/mcptrim"
  url "https://github.com/LexKurion/mcptrim/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8851601173efbc62d60acf834074e119a83f155f2f3fdf24bc50e7878cae4122"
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
