class Skillcrate < Formula
  desc "Open cross-agent SKILL.md pack and installer CLI"
  homepage "https://github.com/LexKurion/skillcrate"
  url "https://github.com/LexKurion/skillcrate/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d24e362b602a199bd55e72a78d7eac4980152f51da88753bcf6787ff258db016"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    if File.exist?(libexec/"bin/skillcrate.ts")
      chmod 0755, libexec/"bin/skillcrate.ts"
      bin.install_symlink libexec/"bin/skillcrate.ts" => "skillcrate"
    end
    if File.exist?(libexec/"dist/bin/skillcrate.js")
      bin.install_symlink libexec/"dist/bin/skillcrate.js" => "skillcrate"
    end
  end

  test do
    system bin/"skillcrate", "--help"
  end
end
