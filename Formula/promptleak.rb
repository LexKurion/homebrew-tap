class Promptleak < Formula
  desc "Local scanner for secrets and PII in prompts and transcripts"
  homepage "https://github.com/LexKurion/promptleak"
  url "https://github.com/LexKurion/promptleak/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "cf61333df7f48ade1417d76e062a55fc8c7f8298f3496ff3632c34c9eb90921e"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    if File.exist?(libexec/"bin/promptleak.ts")
      chmod 0755, libexec/"bin/promptleak.ts"
      bin.install_symlink libexec/"bin/promptleak.ts" => "promptleak"
    end
    if File.exist?(libexec/"dist/bin/promptleak.js")
      bin.install_symlink libexec/"dist/bin/promptleak.js" => "promptleak"
    end
  end

  test do
    system bin/"promptleak", "--help"
  end
end
