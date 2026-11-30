# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.11.1/hgl-ai-2026.11.1-aarch64-apple-darwin.tar.gz"
  version "2026.11.1"
  sha256 "0a9da738007275c71e6c67c67b6222aaa5894ab9fe60c04f29b33e2eebd16cff"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.11.1/hgl-ai-2026.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae34b4f07e74c589547fdf380ba3a3b3ec788ed4a68b9c58be341ea31b6465dc"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.11.1/hgl-ai-2026.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af65d4de3c8e85304dd7b354e93d084ae4b8003a4156de1950074b52f51355af"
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
