# Integration source: 870eaf694bafd3bca61b0de2515d2f0088146327
# Verified GitHub build: https://github.com/russell-parks/codex/actions/runs/47479652161
class CodexLatest < Formula
  desc "Codex CLI from the verified fork integration branch"
  homepage "https://github.com/russell-parks/codex"
  version "20261205.043737"
  license "Apache-2.0"

  livecheck do
    skip "Promoted from verified integration builds by GitHub Actions"
  end

  keg_only "it shares the codex command with the stable fork and upstream cask"

  on_macos do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/integration-870eaf694bafd3bca61b0de2515d2f0088146327/codex-package-aarch64-apple-darwin.tar.gz"
      sha256 "93e843c4247301f9bc4329c2f49d83c35ae9772530096f0930b91a91218ea69a"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/integration-870eaf694bafd3bca61b0de2515d2f0088146327/codex-package-x86_64-apple-darwin.tar.gz"
      sha256 "ca4d0c4660f01b06dd8b5efac6c4e285ad978f087cc1d0ea0d7dd61684f71fb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/russell-parks/codex/releases/download/integration-870eaf694bafd3bca61b0de2515d2f0088146327/codex-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ddeb9ce92e2bf2af3f53c66d43bcb06ba74f2232f67736721b99801e30a4c352"
    end
    on_intel do
      url "https://github.com/russell-parks/codex/releases/download/integration-870eaf694bafd3bca61b0de2515d2f0088146327/codex-package-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ad2705154eaba83558857b94e9b528be222ed44698b6cb6d4274da45edfecdb8"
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
