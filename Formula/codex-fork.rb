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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.2/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "f5308307097fd55bd72b102b87c04fb2e1c01b4a89cabe101f3e35792cdbfb3d"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.2/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.167.2"
      sha256 "9c03317e1a522d106a296c431c9f6f96a82fdfbb4790d399af692757c46b8056"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.2/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e1f04a879db3eebe71ab8b171ef3a213d02dc1e7680977ebc6d5f8a629434fe1"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.167.2/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.167.2"
      sha256 "d76c4f3dcf0de057950887b5b51af1af94f89431cdfbc354e7f8821e4726d57f"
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
