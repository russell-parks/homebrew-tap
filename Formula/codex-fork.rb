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
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.168.0/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "12213e8c0188dec91d645f148340d159af2a9c8cb105da903f9d200d250c1304"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.168.0/codex-package-x86_64-apple-darwin.tar.gz"
      version "0.168.0"
      sha256 "1af6b9d1e633ecc680963607d7c4d65b17739e44c02957ab803314c9a69de9ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.168.0/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "930a6d7342ecbd80cc7dbc015064c0599f070074baca4c539127d3a2144449a2"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/fork-v0.168.0/codex-package-x86_64-unknown-linux-musl.tar.gz"
      version "0.168.0"
      sha256 "bb7edb1860b02744e42dd7aa0cbd8d8a5462cfddb6bde55411301bfa2172ab93"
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
