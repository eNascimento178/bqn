# Installation

The tests run with [CBQN][cbqn-link], the main implementation of BQN.
Install it so that the command `bqn` is on your `PATH`.
The page [Running BQN][running-bqn-link] lists every way to get it.

## Linux and macOS

### With Nix

If you use [Nix][nix-link], install the package `cbqn-replxx`.
It has line editing in the REPL, which the package `cbqn` lacks.

```sh
nix-shell -p cbqn-replxx                   # only in this shell
nix profile install nixpkgs#cbqn-replxx    # for good, with flakes
```

### From source

Build CBQN as its [README][cbqn-readme-link] explains.
Clone it with git: a source archive does not work, because it lacks the git submodules.

```sh
git clone https://github.com/dzaima/CBQN.git
cd CBQN
make
sudo make install
```

`make install` puts `bqn` in `/usr/local/bin`; add `PREFIX=/some/path` to install it in `/some/path/bin` instead.
The build needs a C compiler (gcc 9 or clang 10, or newer), libffi and a C++ compiler; the README says what to add when one of them is missing.

## Windows

Install [WSL][wsl-link], and install CBQN inside it as on [Linux][linux-and-macos-link].
You can also download a Windows binary from the [Windows builds][windows-builds-link] of CBQN.

## Check that it works

Start the REPL with `bqn`, and type `1+1`: it answers `2`.
Run a file with `bqn file.bqn`.

## Other systems

[Running BQN][running-bqn-link] lists packages of CBQN for other systems and package managers, such as `cbqn-git` in the Arch User Repository, `cbqn` in Alpine Linux's edge branch, and `cbqn` in Guix.

## Typing BQN

BQN uses symbols that are not on your keyboard.
In CBQN's REPL and in the [online REPL][online-repl-link], type a backslash and then a key: `\r` gives `↑`, and `\\` a backslash.
The [keymap][keymap-link] shows every key.

- [Editor support][editor-support-link] lists plugins for many editors, such as the [BQN extension][bqn-extension-link] for VS Code, and keyboard layouts for Linux, macOS and Windows.
- [Fonts][fonts-link] lists free fonts that have every BQN symbol, such as [BQN386][bqn386-link].

[cbqn-link]: https://github.com/dzaima/CBQN
[running-bqn-link]: https://mlochbaum.github.io/BQN/running.html
[cbqn-readme-link]: https://github.com/dzaima/CBQN#running
[nix-link]: https://nixos.org/download/
[linux-and-macos-link]: #linux-and-macos
[wsl-link]: https://learn.microsoft.com/windows/wsl/install
[windows-builds-link]: https://github.com/vylsaz/cbqn-win-docker-build/releases
[online-repl-link]: https://mlochbaum.github.io/BQN/try.html
[keymap-link]: https://mlochbaum.github.io/BQN/keymap.html
[editor-support-link]: https://mlochbaum.github.io/BQN/editors/index.html
[bqn-extension-link]: https://marketplace.visualstudio.com/items?itemName=mk12.bqn
[fonts-link]: https://mlochbaum.github.io/BQN/fonts.html
[bqn386-link]: https://github.com/dzaima/BQN386
