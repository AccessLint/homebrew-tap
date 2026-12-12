class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/archive/621aef0b00980ec46b8474ae0a216f45e4a2449e.tar.gz"
  version "0.2.0"
  sha256 "adb1de3140e317ffa99562448c7f141cb82f937c30385f6ed14f9d30193dd04a"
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
    assert_match "voiceover-vm setup", shell_output("#{bin}/voiceover-vm --help")
  end
end
