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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.0/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "05abef59d58d8215468c80f1b8619f240178ec3d98547f35b68c4c102ecba077"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.0/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.169.0"
      sha256 "f5bd3ebc1ba87b1b250f31dc11d101703a0dbdb92ca9030941b575db53343d98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.0/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "81cdd0b8dd3b825dbae7decb38f66f99dbdfe51072a2724f107d7f3899cc12cf"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.169.0/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.169.0"
      sha256 "460aaba24badd060fb1f255722a61a2ea0d04201586208e1da1aff15971d7d44"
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
