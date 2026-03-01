class Recon < Formula
  desc "Code intelligence engine for AI coding assistants"
  homepage "https://agentrecon.dev"
  license "LicenseRef-PolyForm-Shield-1.0.0"
  version "2.0.0-alpha.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgentRecon/agentrecon/releases/download/v#{version}/recon-v#{version}-aarch64-apple-darwin.tar.gz"
      # sha256 "PLACEHOLDER" # Updated by CI on each release
    else
      url "https://github.com/AgentRecon/agentrecon/releases/download/v#{version}/recon-v#{version}-x86_64-apple-darwin.tar.gz"
      # sha256 "PLACEHOLDER" # Updated by CI on each release
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AgentRecon/agentrecon/releases/download/v#{version}/recon-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      # sha256 "PLACEHOLDER" # Updated by CI on each release
    else
      url "https://github.com/AgentRecon/agentrecon/releases/download/v#{version}/recon-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      # sha256 "PLACEHOLDER" # Updated by CI on each release
    end
  end

  def install
    bin.install "recon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recon --version")
  end
end
