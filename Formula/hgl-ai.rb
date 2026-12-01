# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.1/hgl-ai-2026.12.1-aarch64-apple-darwin.tar.gz"
  sha256 "2ae7ac32d6ba18330a838aed1b628dc323b4c165632c12fa819afef49e70f6a2"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.1/hgl-ai-2026.12.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "814a3386c66899be8e032147bed84af2f37fce7890a57c380c86f13259cd0732"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.1/hgl-ai-2026.12.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c2f2584f37552c6f6a043c8c6d5d8d4fbbb4f25273c2e9add1c4ca694c70c406"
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
