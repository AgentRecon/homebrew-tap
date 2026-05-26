class Recon < Formula
  desc "Code intelligence engine for AI coding assistants"
  homepage "https://agentrecon.dev"
  license "LicenseRef-Proprietary"
  version "2.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0/recon-v2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "9f3e8b5729266edf97941f77c12d7fea5480bb72593ea636a01c2469c91eda76"
    else
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0/recon-v2.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "17c6f6cb89648f6d1d3cc47b689504a4f5299756a4bd27bc228a6c1749d05998"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0/recon-v2.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 ""
    else
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.0/recon-v2.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "325cb319aef21425a0330ed57d6bf8ddaf9c90ade7669c4ee54cd85f3b1df273"
    end
  end

  def install
    bin.install "recon"
    # Intel-macOS archive bundles the ONNX Runtime next to the binary
    # (ort load-dynamic); arm64 static-links it, so the file is absent.
    bin.install "libonnxruntime.dylib" if File.exist?("libonnxruntime.dylib")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recon --version")
  end
end
