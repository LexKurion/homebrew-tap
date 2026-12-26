class Edgeflag < Formula
  desc "Edge-native feature flags and instant kill switches"
  homepage "https://github.com/LexKurion/edgeflag"
  url "https://github.com/LexKurion/edgeflag/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "d08cbd0b35c15f78f5e1fcf6e691e504172b37bcb42de09e1b05b079be72b9ef"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/edgeflag.ts" if File.exist?(libexec/"bin/edgeflag.ts")
    if File.exist?(libexec/"dist/bin/edgeflag.js")
      bin.install_symlink libexec/"dist/bin/edgeflag.js" => "edgeflag"
    end
  end

  test do
    assert_predicate libexec/"package.json", :exist?
  end
end
