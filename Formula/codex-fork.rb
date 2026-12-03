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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.171.0/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "e8b477427daa8bde3c63a753efd80687780522776b494371fade6ef2a5f4e94d"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.171.0/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.171.0"
      sha256 "b014f47c5d221b5e428a8af94278279a04896409fad2690d33a210d288bccbe4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.171.0/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "715612db2fa85dcd92ae264afc3210e01941d20e1b710e888d88e0f9267d693c"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.171.0/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.171.0"
      sha256 "27beac5ae9b2ee8b1272168b8a2d10633dc1e3ad1857583095d2032b848d46fd"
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
