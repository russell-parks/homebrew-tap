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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.1/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "ae44fcd9c818e5212d5f74c215ddb4a906f6b989f7855d84b6eb4f7ff9afe02c"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.1/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.169.1"
      sha256 "f2529203beda87e8116ccf8d171f6d73d102cdb671835d141ac46ff3e879b3c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.1/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da969f7b8be8138670566af965d915845b49091faa752d6f0c0d040eb261eb6c"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.1/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.169.1"
      sha256 "48e84ba307b6e6112e41e03f45f66185e2dc4a79d7fcdf90d9f2a305556dce25"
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
