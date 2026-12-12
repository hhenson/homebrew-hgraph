# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.7/hgl-ai-2026.12.7-aarch64-apple-darwin.tar.gz"
  sha256 "355f3186270ce9717dfdb7dc2ae84abc5bd874a97d9a5adfdc0046cf6b9df58c"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.7/hgl-ai-2026.12.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3cbb16c3f19ba0850844dfa5785be76634c68fcedb423f572d3cc432bd3ffe28"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.7/hgl-ai-2026.12.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "04f66071760111a7e87cb38511c1ebc2aee42a3a1cadc09adfdcd85bd75d8cf3"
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
        hgl-ai client install --hub <hub-url-from-server-install> --token-file <token> --host <label>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgl-ai --version")
  end
end
