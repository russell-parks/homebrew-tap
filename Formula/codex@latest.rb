# Integration source: 7cdf02bb0118e0622d29504e30f8bb08ba829273
# Verified GitHub build: https://github.com/russell-parks/codex/actions/runs/47217165738
class CodexATLatest < Formula
  desc "Codex CLI from the verified fork integration branch"
  homepage "https://github.com/russell-parks/codex"
  version "20261203.222522"
  license "Apache-2.0"

  livecheck do
    skip "Promoted from verified integration builds by GitHub Actions"
  end

  keg_only "it shares the codex command with the stable fork and upstream cask"

  on_macos do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/integration-7cdf02bb0118e0622d29504e30f8bb08ba829273/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "c20f705ca24230f4317272479b1eff3173ee58f4c3ffdd9743b6d9a88a7eba2b"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/integration-7cdf02bb0118e0622d29504e30f8bb08ba829273/codex-package-x86_64-apple-darwin.tar.gz"
      sha256 "608bb10aa1196caaa825224c9e484b57a135998a8996f264850dbf9efdbc6248"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/integration-7cdf02bb0118e0622d29504e30f8bb08ba829273/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fccd53cc0964809f7015e7bb7134eb500cdfeacfe6f3586f9c92c5e46f878b9d"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/integration-7cdf02bb0118e0622d29504e30f8bb08ba829273/codex-package-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41e4bea77d4cab982e1d4436266bc9809e93fd47d0b7684d0b60c4bf52dc01f8"
    end
  end

  def install
    libexec.install "bin", "codex-package.json", "codex-path", "codex-resources"
    bin.write_exec_script libexec/"bin/codex"
  end

  test do
    assert_match "codex-cli 0.0.0", shell_output("#{bin}/codex --version")
    assert_match "--worktree-name", shell_output("#{bin}/codex --help")
    assert_match "telemetry", shell_output("#{bin}/codex telemetry --help")
    assert_path_exists libexec/"codex-package.json"
    assert_path_exists libexec/"bin/codex-code-mode-host"
    assert_predicate libexec/"codex-path/rg", :executable?
  end
end
