# frozen_string_literal: true

# Installs the hgl-ai command line from its release archives.
# Rendered by `hgl-ai gh tap formula` from packaging/hgl-ai.rb.tmpl in hhenson/hgl-ai.
class HglAi < Formula
  desc "Coordination tooling for a mixed fleet of coding agents"
  homepage "https://github.com/hhenson/hgl-ai"
  url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.8/hgl-ai-2026.12.8-aarch64-apple-darwin.tar.gz"
  sha256 "4442467ef9b3b76fe5f8abc58d9ea27a58833594f16728486512b64e8c1a111c"
  license "MIT"

  depends_on "git"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.8/hgl-ai-2026.12.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74311b805d71f4ad8fbf41ba8f23745804700344fae781e73d7a7f074a7848ba"
    end
    on_intel do
      url "https://github.com/hhenson/hgl-ai/releases/download/2026.12.8/hgl-ai-2026.12.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b9f4c3704f74ef7c8e7759313a6ea924c68485ef9d6784c34e718d14686c5846"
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
