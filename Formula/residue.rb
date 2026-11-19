# residue: release binaries from https://github.com/whiteheap/residue-cli/releases
class Residue < Formula
  desc "Reclaim storage from Git worktrees without losing work"
  homepage "https://residue.whiteheap.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whiteheap/residue-cli/releases/download/v0.0.16/residue-v0.0.16-aarch64-apple-darwin.tar.gz"
      sha256 "ab2249349e24396d5a98ed2f6ba3043afc8caec9060527c58421f59c89fed46c"
    end
    on_intel do
      url "https://github.com/whiteheap/residue-cli/releases/download/v0.0.16/residue-v0.0.16-x86_64-apple-darwin.tar.gz"
      sha256 "89aeb602bed629fd9c4898ece168d6d88ad5026acef85b35ca1b30a1668839b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whiteheap/residue-cli/releases/download/v0.0.16/residue-v0.0.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "592f043b0159600adbc7be026f2b77e2c346054838cbd08d79dca28f2b192ce1"
    end
    on_intel do
      url "https://github.com/whiteheap/residue-cli/releases/download/v0.0.16/residue-v0.0.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b47b16bbfb5517a15219a2117564645d92f3ece663e346d0bd6ffacc158ae2c"
    end
  end

  def install
    bin.install "residue"
  end

  def caveats
    <<~EOS
      residue needs git 2.36 or later on PATH.
      `residue scan` deletes nothing. `residue remove` asks before it deletes.
      To clean up automatically, run this once. It starts `residue watch` now
      and at every login, on the usual code folders in your home folder, and
      deletes worktrees that pass every check, without asking:
        residue service install
      https://github.com/whiteheap/residue-cli#automate-cleanup
      Turn it off before you uninstall residue:
        residue service uninstall
    EOS
  end

  test do
    assert_match "residue #{version}", shell_output("#{bin}/residue --version")
  end
end
