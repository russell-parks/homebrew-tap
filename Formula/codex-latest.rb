# Integration source: 7dcf6e0bb9bc6066a04efd6bb4eeb47ecf2bf608
# Verified GitHub build: https://github.com/russell-parks/codex/actions/runs/47971938642
class CodexLatest < Formula
  desc "Codex CLI from the verified fork integration branch"
  homepage "https://github.com/russell-parks/codex"
  version "20261208.023436"
  license "Apache-2.0"

  livecheck do
    skip "Promoted from verified integration builds by GitHub Actions"
  end

  keg_only "it shares the codex command with the stable fork and upstream cask"

  on_macos do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/integration-7dcf6e0bb9bc6066a04efd6bb4eeb47ecf2bf608/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "32b505717bad1fb7e5b9c7b7d27ff3d9bdba1147a8572c77e47893e25e5c91cb"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/integration-7dcf6e0bb9bc6066a04efd6bb4eeb47ecf2bf608/codex-package-x86_64-apple-darwin.tar.gz"
      sha256 "ec63945df550ed72d8b6c0d451d9fbd1a25ed78f3fa4b42c7e3a1b36b31702cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/integration-7dcf6e0bb9bc6066a04efd6bb4eeb47ecf2bf608/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af2ab090914fbfa6f38c01ad465d6343b701cd5d7675329459964f7929bde05c"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/integration-7dcf6e0bb9bc6066a04efd6bb4eeb47ecf2bf608/codex-package-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7579a4be7fcbb7f3a6167149d0d5f3c4832d4078e09ed18d66a6f1bcb6a9f5a9"
    end
  end

  def install
    libexec.install "bin", "codex-package.json", "codex-path", "codex-resources"
    bin.write_exec_script libexec/"bin/codex"
  end

  test do
    output = shell_output("#{bin}/codex --version")
    assert_match "codex-cli 0.174.0+fork.7dcf6e0bb9bc6066a04efd6bb4eeb47ecf2bf608", output
    assert_match "--worktree-name", shell_output("#{bin}/codex --help")
    assert_match "telemetry", shell_output("#{bin}/codex telemetry --help")
    assert_path_exists libexec/"codex-package.json"
    assert_path_exists libexec/"bin/codex-code-mode-host"
    assert_predicate libexec/"codex-path/rg", :executable?
  end
end
