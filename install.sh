#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
[[ $(uname -s) == Linux && $(uname -m) == x86_64 ]] || { echo 'Use native x86-64 Linux.' >&2; exit 1; }
[[ $(id -u) != 0 ]] || { echo 'Run this command as your normal user, without sudo.' >&2; exit 1; }
command -v pacman >/dev/null || { echo 'This installer targets CachyOS / Arch Linux.' >&2; exit 1; }
command -v sudo >/dev/null || { echo 'sudo is required to install runtime dependencies.' >&2; exit 1; }
echo 'HalWare Linux Preview - no login or licence key required'
echo 'Approve runtime dependencies when pacman asks.'
sudo pacman -S --needed gtk4 gtk4-layer-shell libepoxy wayland libglvnd gdk-pixbuf2 zstd openssl gcc-libs libxcb python </dev/tty
python3 - <<'PY'
import hashlib,stat,subprocess,tarfile,tempfile,urllib.request
from pathlib import Path,PurePosixPath
URL='https://raw.githubusercontent.com/DiyanDeveloper/desktop-runtime-downloads/d8ef536125250e59d6ec8f2bb867532a00d55c40/linux/HalWare-Linux-0.1.2-x86_64.tar.xz'
SHA256='42b6987cc2dc8c85595ee312ee18b0e7cfe81255583f6ea8ebf5d59d1ece9f7d'
PREFIX='HalWare-Linux-0.1.2'
expected={'build/ack','install-preview.sh','uninstall-preview.sh','THIRD-PARTY-NOTICES.txt','README.txt'}
with tempfile.TemporaryDirectory(prefix='halware-install-') as scratch:
    scratch=Path(scratch);archive=scratch/'runtime.tar.xz'
    print('Downloading the verified runtime...',flush=True)
    request=urllib.request.Request(URL,headers={'User-Agent':'HalWare-Linux-Installer/0.1.2'})
    with urllib.request.urlopen(request,timeout=120) as response,archive.open('wb') as output:
        total=0
        while chunk:=response.read(1024*1024):
            total+=len(chunk)
            if total>128*1024*1024:raise SystemExit('Runtime download exceeded the size limit')
            output.write(chunk)
    if hashlib.sha256(archive.read_bytes()).hexdigest()!=SHA256:raise SystemExit('Runtime checksum mismatch; nothing was installed')
    with tarfile.open(archive,mode='r:xz') as tar:
        entries=tar.getmembers();seen=set()
        if len(entries)>32 or sum(i.size for i in entries)>256*1024*1024:raise SystemExit('Invalid runtime archive size')
        for entry in entries:
            path=PurePosixPath(entry.name)
            if path.is_absolute() or '..' in path.parts or not path.parts or path.parts[0]!=PREFIX or chr(92) in entry.name or entry.name in seen or not entry.isfile():raise SystemExit('Unsafe runtime archive entry')
            seen.add(entry.name)
        if seen!={PREFIX+'/'+name for name in expected}:raise SystemExit('Unexpected runtime files')
        # Only validated regular files; never extract links/devices or permissions.
        for entry in entries:
            target=scratch/entry.name;target.parent.mkdir(parents=True,exist_ok=True)
            with tar.extractfile(entry) as src,target.open('wb') as dst:dst.write(src.read())
    root=scratch/PREFIX
    linked=subprocess.run(['ldd',str(root/'build/ack')],capture_output=True,text=True)
    if linked.returncode or 'not found' in linked.stdout+linked.stderr:
        print(linked.stdout+linked.stderr)
        raise SystemExit('Runtime dependencies do not match this build. Update CachyOS normally, then rerun the installer.')
    subprocess.run(['sh',str(root/'install-preview.sh')],check=True)
print('Installed. Open HalWare Linux Preview from your application menu.')
print('No login, key, RPC, auto-updater or automatic driver setup.')
print('Native X11 preview included. KDE gameplay support remains unverified.')
PY
