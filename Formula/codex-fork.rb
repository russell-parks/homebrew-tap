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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.174.0/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "84fd01a37274c806fd1013b00f3a0435acc60c823828ad0140f6de45392fbc7d"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.174.0/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.174.0"
      sha256 "d6d63853e35a34130cfe473876ced32ef11c72725550076a2175395083b4d6f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.174.0/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "66e85037b6307e14d13cc9f39d500194cc5de92a32bce03e4f642b60be310d81"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.174.0/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.174.0"
      sha256 "ccb384f5db279c9e51bd3fa1d45e9309fb7b35d057bcae1bcf292ee9fa46ab87"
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
