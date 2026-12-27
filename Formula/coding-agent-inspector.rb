class CodingAgentInspector < Formula
  desc "Watch what coding agents do: model calls, tools, subagents, tokens and cost"
  homepage "https://github.com/ionionascu/coding-agent-inspector"
  url "https://github.com/ionionascu/coding-agent-inspector/releases/download/v0.1.0-alpha.10/coding-agent-inspector-v0.1.0-alpha.10-aarch64-apple-darwin.tar.gz"
  sha256 "ede637a002689a8bf37f221e7986dcc541cc49368cb908ec7e5281405cf239ff"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/ionionascu/coding-agent-inspector/releases/download/v0.1.0-alpha.10/coding-agent-inspector-v0.1.0-alpha.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cec7118ccb2e818e336fb13974968dbf984900aa7a42e411f164c3e30f7605f2"
    end
    on_intel do
      url "https://github.com/ionionascu/coding-agent-inspector/releases/download/v0.1.0-alpha.10/coding-agent-inspector-v0.1.0-alpha.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0445050c53ea3a9e3a4870960f7569098a7fdf20c7032ec4e1fd81c81be2b5d7"
    end
  end

  def install
    bin.install "coding-agent-inspector", "session-compare"
    doc.install "THIRD-PARTY.txt"
  end

  def caveats
    <<~EOS
      In your project, run Claude Code or Codex and watch it in your browser:
        coding-agent-inspector claude
        coding-agent-inspector codex

      The inspector keeps running in the background. Stop it, also before an upgrade, with:
        coding-agent-inspector stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coding-agent-inspector --version")
    assert_match version.to_s, shell_output("#{bin}/session-compare --version")
  end
end
