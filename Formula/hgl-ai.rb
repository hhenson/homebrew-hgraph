# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.2/hgl-ai-2026.12.2-aarch64-apple-darwin.tar.gz"
  sha256 "075fd59ccf162a5e8e8a66b12b584e832b5126d0cbee686f1ea35f89a671b131"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.2/hgl-ai-2026.12.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fee173079e4fea948d96412ee3ba66308ce2381744a907759c2bc2a73c14a198"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.2/hgl-ai-2026.12.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa17496a730c2071d22ddd1bdbb4b0b20df0d0e79cbf2791925e070f0accd6e6"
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
