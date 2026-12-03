class CodexFork < Formula
  desc "Codex CLI with Russell Parks' worktree, authentication, and telemetry patches"
  homepage "https://github.com/russell-parks/codex"
  license "Apache-2.0"

  livecheck do
    skip "Fork builds are updated manually"
  end

  keg_only "it shares the codex command with the upstream Codex cask"

  on_macos do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.170.0/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "918f0b8552fdc3c22ef7c53bce22a830ea4ca8867a31ea5da073fae802785bfb"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.170.0/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.170.0"
      sha256 "dabec304435e59d396f7086836a2118a4bb06f46b943b1506f5d1e0575012f14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.170.0/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdede9680802822051da027585c50b9f4f0850388b011418cd3f3dadd7438ae9"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.170.0/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.170.0"
      sha256 "a0785ba2b3f9a353f20828c5b593110960b6eea54ffcb358d4cdea4baf33e173"
    end
  end

  def install
    libexec.install "bin", "codex-package.json", "codex-path", "codex-resources"
    bin.write_exec_script libexec/"bin/codex"
  end

  test do
    assert_match "codex-cli #{version}", shell_output("#{bin}/codex --version")
    assert_match "--worktree-name", shell_output("#{bin}/codex --help")
    assert_match "telemetry", shell_output("#{bin}/codex telemetry --help")
    assert_path_exists libexec/"codex-package.json"
    assert_path_exists libexec/"bin/codex-code-mode-host"
    assert_predicate libexec/"codex-path/rg", :executable?
  end
end
