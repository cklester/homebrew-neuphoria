# Install Neuphoria

[Neuphoria](https://github.com/cklester/neuphoria) is a small, readable and fast
programming language. This repository lets two package managers install it.

**Windows**, with [Scoop](https://scoop.sh):

```powershell
scoop bucket add neuphoria https://github.com/cklester/homebrew-neuphoria
scoop install neuphoria
```

If you don't have Scoop, install it first. In PowerShell, not as administrator:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

**macOS and Linux**, with [Homebrew](https://brew.sh):

```sh
brew install cklester/neuphoria/neuphoria
```

If you don't have Homebrew, <https://brew.sh> has the one line that installs it.

You need neither: the [downloads](https://github.com/cklester/neuphoria/releases)
run from any folder.

Either one gives you `neu`, which runs programs, `neuc`, which makes programs that
run on their own, and `neupkg`, which gets packages.

`update.py` writes `bucket/neuphoria.json` and `Formula/neuphoria.rb`. Every day, a
workflow looks for a new release, installs it on each system, and commits the two
files if that worked. If GitHub has no Mac with Apple silicon free, it commits them
without that check, and tries that Mac again each day until it has passed.
