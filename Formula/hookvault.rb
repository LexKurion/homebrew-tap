class Hookvault < Formula
  desc "Self-hosted webhook gateway with SQLite queue and DLQ"
  homepage "https://github.com/LexKurion/hookvault"
  url "https://github.com/LexKurion/hookvault/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "345aea122f3443294d6a1ce8b66be5c2fe8d361142589393546d56322c4ae1af"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/hookvault.ts" if File.exist?(libexec/"bin/hookvault.ts")
    if File.exist?(libexec/"dist/bin/hookvault.js")
      bin.install_symlink libexec/"dist/bin/hookvault.js" => "hookvault"
    end
  end

  test do
    assert_predicate libexec/"package.json", :exist?
  end
end
