# Machine Spirit

A portable setup for macOS Terminal, zsh and Vim. After downloading the
folder, installation works offline using only the tools included with macOS.
No administrator access, package manager, developer tools or plugin downloads
are required.

## One-time setup

Download the ZIP and unzip it in Finder. In Terminal, type `/bin/zsh -f `
(including the final space), drag `install.zsh` into the window and press Return.
Or, from the extracted folder:

```sh
/bin/zsh -f install.zsh
```

Open a new tab with **⌘T**. The installer writes standalone `~/.zshrc` and
`~/.vimrc` files. You can delete the download after installation and importing
the optional profile.

- **Shell only:** `/bin/zsh -f install.zsh --shell-only` leaves Vim untouched.
- **Existing settings:** the installer stops before changing conflicting files.
  Use `--replace` to move them to the private backup directory printed during
  installation. `~/.zprofile` and installed apps are left alone.
- **Updates:** download the latest folder and run the installer again. Identical
  files are skipped. Review local edits before using `--replace`.
- **Rollback:** move the generated files aside and restore the corresponding
  files from the backup, then open a new tab.

## Terminal

Apple's Basic profile works as-is. For a charcoal background, warm text,
an amber cursor and SF Mono 13 pt, double-click **terminal/Machine Spirit.terminal**.
To keep it for new windows, choose **Terminal → Settings → Profiles →
Machine Spirit → Default**. Choose it in **General** too if Terminal opens a
specific startup profile.

```text
mario@mac ~ %
mario@mac ~/machine-spirit (main ✎) %
```

The path is blue. A red `%` indicates a failed command. When Git is already
available, the prompt shows the branch inside a repository and a pencil for
staged, unstaged or untracked changes. On a fresh Mac the Git section stays
hidden. `ls` uses colors, `ll` lists details and Tab completes commands.

## Vim

Vim uses its built-in Retrobox colors, with Desert as a fallback on older Macs.
Start Vim in a project directory to search from there.

| Keys | Action |
| --- | --- |
| `Space ps` | Find a file by name; use Tab to complete |
| `Space bs` | List buffers and select one by number |
| `Space rs` | Search files for literal text and open results |
| `Space e` | Reopen search results |
| `Space gd` | Find a local declaration with Vim's `gd` |
| `Space f` | Reindent the file |
| `Space Space` | Clear search highlighting |
| `Ctrl-N` / `Ctrl-P` | Complete words in insert mode |

To test installation in a temporary home directory, run
`/bin/zsh -f tests/install.zsh`.
