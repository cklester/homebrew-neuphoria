# Install Neuphoria

[Neuphoria](https://github.com/cklester/neuphoria) is a small, readable and fast
programming language. This repository lets two package managers install it.

**Windows**, with [Scoop](https://scoop.sh):

```powershell
scoop bucket add neuphoria https://github.com/cklester/homebrew-neuphoria
scoop install neuphoria
```

**macOS and Linux**, with [Homebrew](https://brew.sh):

```sh
brew install cklester/neuphoria/neuphoria
```

Either one gives you `neu`, which runs programs, and `neuc`, which makes programs
that run on their own.

`update.py` writes `bucket/neuphoria.json` and `Formula/neuphoria.rb`. Every day, a
workflow looks for a new release, installs it on each system, and commits the two
files if that worked.
