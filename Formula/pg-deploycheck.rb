class PgDeploycheck < Formula
  desc "PostgreSQL migration lock analyzer and env secret scanner"
  homepage "https://github.com/LexKurion/pg-deploycheck"
  url "https://github.com/LexKurion/pg-deploycheck/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "0bb1a3c2e920ab5c309f2535f957c66d3ca2845d4811462f809c9f1daf66dff9"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/pg-deploycheck.ts" if File.exist?(libexec/"bin/pg-deploycheck.ts")
    if File.exist?(libexec/"dist/bin/pg-deploycheck.js")
      bin.install_symlink libexec/"dist/bin/pg-deploycheck.js" => "pg-deploycheck"
    end
  end

  test do
    assert_predicate libexec/"package.json", :exist?
  end
end
