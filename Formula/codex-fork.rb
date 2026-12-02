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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.1/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "7dfef8b551c18ca0e99cbe97ca005f99e12da970be0dc82b60a7ae4ed2f67f82"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.1/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.167.1"
      sha256 "fcb15c44bd9b71df581b3519e5a6c98892cc1454261dbe602853f880f0945a02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.1/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a16b6de58d322b2d6182680c9f66491c5b18f4d7341e29f9d8975f45cbf878f"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.1/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.167.1"
      sha256 "66de478b9afadd5d2d60c94daf4259421d31794553d7fbff11bd2d88f1e0bb02"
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
