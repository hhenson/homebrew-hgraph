# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.11.2/hgl-ai-2026.11.2-aarch64-apple-darwin.tar.gz"
  sha256 "b6ad21719a17c610d781b6f3a0b83691a79d144f611a84d1360c6ae28926254c"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.11.2/hgl-ai-2026.11.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fdebe46d786e18e18255fb80e7e9ba96e2ed40d720cdf2fbb5c61ff264410c45"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.11.2/hgl-ai-2026.11.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9914984614eaf09bc1c8282fd98cbe00a261327322d8a9cb4b9077de054b8106"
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
