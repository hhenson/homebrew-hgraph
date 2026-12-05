# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.4/hgl-ai-2026.12.4-aarch64-apple-darwin.tar.gz"
  sha256 "8ebb1e811c5376071105f05823071d382ab93c30bc439b2eeae4ec490232f347"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.4/hgl-ai-2026.12.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3647de8be8c7aaa75aef99d8809710db8c365b0a537251c438dfc92a8961a1e4"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.4/hgl-ai-2026.12.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf9a1403537db4d9502b0d858ed20e91a8fc00abfa4757aca58b0dc42ec01164"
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
