# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.5/hgl-ai-2026.12.5-aarch64-apple-darwin.tar.gz"
  sha256 "021e6d216cb324c8e71f8e43b4d52a0b82acd4eb9f2674c6da7c329c281f6a45"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.5/hgl-ai-2026.12.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e1284f9e4c0c8a3949fe5c2e653854b625c24e73a69f62fa0166575801d8c57"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.5/hgl-ai-2026.12.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a65e654e90b9926f5bbafea3064e840ae39330575f45a449bf572a4e570b88c9"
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
