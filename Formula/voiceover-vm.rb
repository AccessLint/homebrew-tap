class VoiceoverVm < Formula
  desc "Provision a Tart VM for AccessLint VoiceOver"
  homepage "https://github.com/AccessLint/screenreaders"
  url "https://github.com/AccessLint/screenreaders/releases/download/voiceover-mcp-v0.1.0/voiceover-mcp-0.1.0-darwin-arm64.tgz"
  version "0.1.0"
  sha256 "1a2478480d8a9a2951f1d8745fa8750ca0c389d9b32f3ebdf20049b9d38d47a6"
  license "MIT"

  depends_on arch: :arm64
  depends_on "openai/tools/tart"

  def install
    bin.install "deploy/provision-tart.sh" => "voiceover-vm"
  end

  test do
    system "/bin/bash", "-n", bin/"voiceover-vm"
  end
end
