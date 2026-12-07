# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.6/hgl-ai-2026.12.6-aarch64-apple-darwin.tar.gz"
  sha256 "e86157a57ee67cf83ebc49e20a13c62c1eafaab0626ed4fcb12e87bc1d7db459"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.6/hgl-ai-2026.12.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "671eda0274eb6711ac9cec1e93d18288f5fa2ed8b63daa85fda5e143e62c708b"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.6/hgl-ai-2026.12.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b98a0605891a7c6ebb6a043828443effb6a3dae2e84b97e15e9356af0112a5bf"
    end
  end

  def install
    bin.install "hgl-ai"
  end

  def caveats
    <<~EOS
      On the one host that runs the hub (it installs nats-server when it is missing):
        hgl-ai server install
      On every host, the hub's too:
        hgl-ai client install --hub nats://<hub>:4222 --token-file <token> --host <label>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgl-ai --version")
  end
end
