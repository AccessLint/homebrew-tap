class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/releases/download/voiceover-vm-v0.5.3/voiceover-vm-0.5.3-darwin-arm64.tgz"
  version "0.5.3"
  sha256 "4c199f560fde1c1c21a420ddf784f298c19153d43b94c17a3ed5bbd84ba484ce"
  license "MIT"

  depends_on arch: :arm64
  depends_on "openai/tools/tart"
  depends_on "node"

  def install
    libexec.install "deploy/voiceover-vm", "deploy/provision-tart.sh", "deploy/install-archive.sh"
    libexec.install "packages/voiceover-mcp/lib/tart-mcp.cjs"
    bin.write_exec_script libexec/"voiceover-vm"
  end

  test do
    help = shell_output("#{bin}/voiceover-vm --help")
    assert_match "voiceover-vm setup", help
    assert_match "voiceover-vm forward PORT", help
    assert_match "Usage: voiceover-vm forward", shell_output("#{bin}/voiceover-vm forward 0 2>&1", 1)
  end
end
