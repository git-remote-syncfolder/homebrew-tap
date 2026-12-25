class GitRemoteSyncfolder < Formula
  desc "Use a synced folder as a Git remote"
  homepage "https://gitlab.com/git-remote-syncfolder/git-remote-syncfolder"
  url "https://gitlab.com/git-remote-syncfolder/git-remote-syncfolder.git",
      revision: "50f8bb290269f76960e0b63be59e73829d78eb16"
  version "0.0.0-20261224094841-50f8bb290269"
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
