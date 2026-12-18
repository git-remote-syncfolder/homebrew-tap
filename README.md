# homebrew-tap

Homebrew tap for [git-remote-syncfolder](https://gitlab.com/git-remote-syncfolder/git-remote-syncfolder).

```sh
brew install git-remote-syncfolder/tap/git-remote-syncfolder
```

## GitLab and GitHub

The source is on [GitLab](https://gitlab.com/git-remote-syncfolder/homebrew-tap); push changes
there. It is push-mirrored to [GitHub](https://github.com/git-remote-syncfolder/homebrew-tap),
because Homebrew resolves the short tap name `git-remote-syncfolder/tap` to GitHub.

To use GitLab directly instead, tap it with its URL before installing:

```sh
brew tap git-remote-syncfolder/tap https://gitlab.com/git-remote-syncfolder/homebrew-tap
```

## Update the formula

Pin a commit of `main` whose pipeline passed; `version` is its Go pseudo-version without the
leading `v`. Print both lines for `Formula/git-remote-syncfolder.rb` (replace `main` with a commit
hash to pin that commit):

```sh
GOPROXY=direct go list -m -f 'revision: "{{.Origin.Hash}}"{{"\n"}}version "{{slice .Version 1}}"' gitlab.com/git-remote-syncfolder/git-remote-syncfolder@main
```
