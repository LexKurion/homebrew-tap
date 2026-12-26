class Skillcrate < Formula
  desc "Open cross-agent SKILL.md pack and installer CLI"
  homepage "https://github.com/LexKurion/skillcrate"
  url "https://github.com/LexKurion/skillcrate/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d24e362b602a199bd55e72a78d7eac4980152f51da88753bcf6787ff258db016"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/skillcrate.ts" if File.exist?(libexec/"bin/skillcrate.ts")
    if File.exist?(libexec/"dist/bin/skillcrate.js")
      bin.install_symlink libexec/"dist/bin/skillcrate.js" => "skillcrate"
    end
  end

  test do
    assert_predicate libexec/"package.json", :exist?
  end
end
