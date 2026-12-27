class Promptleak < Formula
  desc "Local scanner for secrets and PII in prompts and transcripts"
  homepage "https://github.com/LexKurion/promptleak"
  url "https://github.com/LexKurion/promptleak/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "acf98bad0e015bfb929b6c00e13cf4fed56f32976c1c4c84073050fbcb7f771c"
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
