class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/archive/ee88044c8f0215254ceb2f0654ba99e2390b9e51.tar.gz"
  version "0.5.2"
  sha256 "31e8c59b0ed5b541235e8209696d13d15719418b6b4b9871d5c43ad7939074a7"
  license "MIT"

  depends_on arch: :arm64
  depends_on "openai/tools/tart"

  def install
    deploy = buildpath/"deploy"
    deploy = buildpath/"packages/voiceover-mcp/deploy" unless deploy.directory?
    libexec.install deploy/"provision-tart.sh" => "voiceover-vm"
    libexec.install deploy/"install-archive.sh"
    bin.write_exec_script libexec/"voiceover-vm"
  end

  test do
    help = shell_output("#{bin}/voiceover-vm --help")
    assert_match "voiceover-vm setup", help
    assert_match "voiceover-vm forward PORT", help
    assert_match "Usage: voiceover-vm forward", shell_output("#{bin}/voiceover-vm forward 0 2>&1", 1)
  end
end
