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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.173.0/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "9a29f88c720d456136ab9e1979461aeb1269cc8ef756211c4d3dc3e8928b2911"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.173.0/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.173.0"
      sha256 "b6ef36b89b26c45ab80f041eecd08c1cc8cd9a1a954ab9dd615239c0372242a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.173.0/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c110cce85b2a845d33650a9353f6d1ae1c40893607ee00ec996d2df1ddc0698f"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.173.0/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.173.0"
      sha256 "9f303c505cb9950f983cc5d82d6acb89a65c67001cddf74583dc47790f7a2d9a"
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
