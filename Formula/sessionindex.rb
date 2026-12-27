class Sessionindex < Formula
  desc "Local SQLite FTS5 search and web UI for AI coding sessions"
  homepage "https://github.com/LexKurion/sessionindex"
  url "https://github.com/LexKurion/sessionindex/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "70807462d4aeb0a021b4fbc60f4eb5ca9fbfc77b9eff99e2f1b4c927c02c3571"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    if File.exist?(libexec/"bin/sessionindex.ts")
      chmod 0755, libexec/"bin/sessionindex.ts"
      bin.install_symlink libexec/"bin/sessionindex.ts" => "sessionindex"
    end
    if File.exist?(libexec/"dist/bin/sessionindex.js")
      bin.install_symlink libexec/"dist/bin/sessionindex.js" => "sessionindex"
    end
  end

  test do
    system bin/"sessionindex", "--help"
  end
end
