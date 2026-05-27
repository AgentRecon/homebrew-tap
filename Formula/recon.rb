class Recon < Formula
  desc "Code intelligence engine for AI coding assistants"
  homepage "https://agentrecon.dev"
  license "LicenseRef-Proprietary"
  version "2.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.1/recon-v2.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "e7a1f087d26b89196372bd1198471ed82e5572de97f0fc43533a32c28a339f6a"
    else
      url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.1/recon-v2.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "70a87e63fb4610eb8efe1e79d7b5471147be497b82fbb9b77c22335f0a1db57b"
    end
  end

  on_linux do
    # Only x86_64 Linux is built (no aarch64-unknown-linux-gnu target).
    url "https://github.com/AgentRecon/agentrecon/releases/download/v2.0.1/recon-v2.0.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "35bb4fae83ac2d39a4c4c4369a4789a8ce639af55f2ae252d304f44c4b95c91e"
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
