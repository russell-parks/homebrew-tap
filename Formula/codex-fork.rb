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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.172.0/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "94bd5ba2e9bece6234536a11cd7b2781fbb9949d4bcd00c821c8ed5eddf2aee1"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.172.0/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.172.0"
      sha256 "e102793658126c212759f228c14ff7085c540d4fcf79925249dd0a346c9d618f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.172.0/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7417ede2c1f48fb3fb061e9f3ef9dc3d8f129e3416fab344f2213ee872b053be"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.172.0/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.172.0"
      sha256 "24eae0108a5a7175231b0d21663a16a00070d275653c67e24a06c203c180f512"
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
