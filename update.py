#!/usr/bin/env python3
"""Write bucket/neuphoria.json (Scoop) and Formula/neuphoria.rb (Homebrew).

    python update.py [VERSION]

VERSION is a published release of Neuphoria, such as 1.0.0-alpha.2. Without it,
the newest is used, alphas too. The checksums come from the release's
SHA256SUMS. Change this file, not the two that it writes.
"""
import json, os, re, sys, urllib.request

REPO = "cklester/neuphoria"
HOME = f"https://github.com/{REPO}"
ABOUT = "Programming language: small, readable and fast, a modern Euphoria"

def get(url):
    request = urllib.request.Request(url, headers={"User-Agent": "neuphoria-packages"})
    if url.startswith("https://api.github.com/") and os.environ.get("GH_TOKEN"):
        request.add_header("Authorization", "Bearer " + os.environ["GH_TOKEN"])
    with urllib.request.urlopen(request, timeout=60) as answer:
        return answer.read().decode()

def newest():
    releases = [r for r in json.loads(get(f"https://api.github.com/repos/{REPO}/releases"))
                if not r["draft"] and re.fullmatch(r"v\d[\w.-]*", r["tag_name"])]
    return max(releases, key=lambda r: r["published_at"])["tag_name"][1:]

version = sys.argv[1] if len(sys.argv) > 1 else newest()
if not re.fullmatch(r"\d[\w.-]*", version):
    sys.exit(f"{version} is not a version")
sums = {name.lstrip("*"): sha for sha, name in
        (line.split() for line in get(f"{HOME}/releases/download/v{version}/SHA256SUMS").splitlines() if line.strip())}

def package(system):
    name = f"neuphoria-{version}-{system}"
    if not re.fullmatch("[0-9a-f]{64}", sums.get(name, "")):
        sys.exit(f"SHA256SUMS of {version} has no {name}")
    return f"{HOME}/releases/download/v{version}/{name}", sums[name]

if version in ("1.0.0-alpha.1", "1.0.0-alpha.2"):
    # neuc needs Zig, and Homebrew's own zig does not run on older Linuxes
    sys.exit(f"{version} came without Zig: 1.0.0-alpha.3 is the first for Scoop and Homebrew")

url, sha = package("windows-x64.zip")
scoop = {
    "version": version,
    "description": ABOUT,
    "homepage": HOME,
    "license": "MIT",
    "architecture": {"64bit": {"url": url, "hash": sha,
                               "extract_dir": f"neuphoria-{version}-windows-x64"}},
    "bin": ["bin\\neu.exe", "bin\\neuc.exe", "bin\\neuw.exe", "bin\\neupkg.exe"],
    "notes": ["To open .neu programs with a double-click, run:", '  & "$dir\\file-types.cmd"'],
}
with open("bucket/neuphoria.json", "w", encoding="utf-8", newline="\n") as f:
    f.write(json.dumps(scoop, indent=4) + "\n")

def block(cpu, system):
    url, sha = package(system + ".tar.gz")
    return f'    on_{cpu} do\n      url "{url}"\n      sha256 "{sha}"\n    end\n'

formula = f'''# Written by update.py: change that file, not this one.
class Neuphoria < Formula
  desc "{ABOUT}"
  homepage "{HOME}"
  version "{version}"
  license "MIT"

  on_macos do
{block("arm", "macos-arm64")}{block("intel", "macos-x64")}  end

  on_linux do
{block("arm", "linux-arm64")}{block("intel", "linux-x64")}  end

  # The files stay as the release has them.
  skip_clean "libexec"

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/neu", libexec/"bin/neuc", libexec/"bin/neupkg"
  end

  test do
    (testpath/"hello.neu").write 'puts(1, "hello\\n")'
    assert_equal "hello\\n", shell_output("#{{bin}}/neu -batch hello.neu")
    system bin/"neuc", "-batch", "hello.neu"
    assert_equal "hello\\n", shell_output("./hello")
    system bin/"neupkg", "new", "game"
    assert_match "Hello from game!", shell_output("#{{bin}}/neu -batch game/game.neu")
  end
end
'''
with open("Formula/neuphoria.rb", "w", encoding="utf-8", newline="\n") as f:
    f.write(formula)
print(version)
