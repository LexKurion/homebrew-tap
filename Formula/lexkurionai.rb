class Lexkurionai < Formula
  desc "Local MCP bridge between Claude, Codex, and Gemini tools"
  homepage "https://github.com/LexKurion/lexkurionai"
  url "https://github.com/LexKurion/lexkurionai/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "221280bbbbe10423726f0b9daf84bb072431b19b14d0d5ee250bc2a002fb3845"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/lexkurionai.ts" if File.exist?(libexec/"bin/lexkurionai.ts")
    if File.exist?(libexec/"dist/bin/lexkurionai.js")
      bin.install_symlink libexec/"dist/bin/lexkurionai.js" => "lexkurionai"
    end
  end

  test do
    assert_predicate libexec/"package.json", :exist?
  end
end
