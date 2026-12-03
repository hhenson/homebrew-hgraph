# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.3/hgl-ai-2026.12.3-aarch64-apple-darwin.tar.gz"
  sha256 "b0856396719d234083bb6824c5c7bd5036a0e117aa48c872ce17fa9d36547b90"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.3/hgl-ai-2026.12.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0f4f37df8a203ef4adeec35f616d78fa5bdd5640a5abdb98e6c80ad1df7dd9ca"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.3/hgl-ai-2026.12.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7bafd84d32bb557f67eb362b684605c5d0b4c6021d1bac173dc6bd9203e8e47"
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
