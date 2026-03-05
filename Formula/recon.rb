class Recon < Formula
  desc "Code intelligence engine for AI coding assistants"
  homepage "https://agentrecon.dev"
  license "LicenseRef-Proprietary"
  version "2.0.0-alpha.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0-alpha.5/recon-v2.0.0-alpha.5-aarch64-apple-darwin.tar.gz"
      sha256 "2571cf449ed7b9ed5852aed8ccd977e07723c886f0236d0e0ef1455dd8cc911b"
    else
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0-alpha.5/recon-v2.0.0-alpha.5-x86_64-apple-darwin.tar.gz"
      sha256 "902a2248522add316f0f4e18c739da753747e0106fc25aa9c026dc69bffbd613"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0-alpha.5/recon-v2.0.0-alpha.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca9f3f9d74a848bf4ac289363a355622a145f4d1a0dd0dd6f591d0ef7be5d1d7"
    else
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0-alpha.5/recon-v2.0.0-alpha.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ebc861ec6d828630a357bbf30c6ec6f9bf8a7e4f15310b85d8e59af508d67d7"
    end
  end

  def install
    bin.install "recon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recon --version")
  end
end
