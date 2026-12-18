class GitRemoteSyncfolder < Formula
  desc "Use a synced folder as a Git remote"
  homepage "https://gitlab.com/git-remote-syncfolder/git-remote-syncfolder"
  url "https://gitlab.com/git-remote-syncfolder/git-remote-syncfolder.git",
      revision: "ee0af7fde57aeb0db9065372a74b7679a8033043"
  version "0.0.0-20261218161941-ee0af7fde57a"
  license "MIT"
  head "https://gitlab.com/git-remote-syncfolder/git-remote-syncfolder.git", branch: "main"

  depends_on "go" => :build

  def install
    # Pure Go, as the design requires.
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args
  end

  test do
    assert_match "git-remote-syncfolder", shell_output("#{bin}/git-remote-syncfolder --version")
  end
end
