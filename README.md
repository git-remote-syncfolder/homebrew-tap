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

A daily pipeline schedule pins the newest commit of `main` whose pipeline passed, tests the formula
and pushes it. To update right away, run the schedule by hand.

This needs a schedule on `main` (Build > Pipeline schedules) owned by a user who may push there, and
"Allow Git push requests to the repository" (Settings > CI/CD > Job token permissions).
