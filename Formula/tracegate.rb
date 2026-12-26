class Tracegate < Formula
  desc "Git-native AI and MCP regression tester for CI/CD"
  homepage "https://github.com/LexKurion/tracegate"
  url "https://github.com/LexKurion/tracegate/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2440554e3a7994f65e5ca2158e11775c4411bae4a5f4aa229cececd4ff430e66"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/tracegate.ts" if File.exist?(libexec/"bin/tracegate.ts")
    if File.exist?(libexec/"dist/bin/tracegate.js")
      bin.install_symlink libexec/"dist/bin/tracegate.js" => "tracegate"
    end
  end

  test do
    assert_predicate libexec/"package.json", :exist?
  end
end
