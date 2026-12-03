# Windows Command Prompt setup

These scripts configure CMD aliases and the Visual Studio build environment. They are Windows-only and are not GNU Stow packages.

## Load setup into an existing CMD session

Run:

```cmd
call "C:\path\to\dotfiles\windows\cmd\cmdsetup.bat"
```

Replace the example path with the location of your dotfiles clone. The batch files resolve the repository root relative to their own location.

## Open a new configured CMD session

Run:

```cmd
cmd.exe /k ""C:\path\to\dotfiles\windows\cmd\cmdsetup.bat""
```

The doubled outer quotes let CMD pass a quoted batch-file path to the new command interpreter, including when the repository path contains spaces.

## Commands

| Command | Behaviour |
| --- | --- |
| `ls` | `eza` when installed; otherwise `dir` |
| `ll` | `eza -lah` when installed; otherwise `dir /a` |
| `lf` | Runs lf with directory-change integration, when `lf.exe` is available |
| `vc` | Loads the Visual Studio x64 C++ build environment |
| `clear` | Clears the CMD screen |
| `alias` | Lists the active DOSKEY macros |
| `rm` | Deletes files using `del` |

## Optional dependencies

- **eza:** If it is not on PATH, `ls` and `ll` fall back to `dir`.
- **lf:** Install `lf.exe` and add it to PATH, or place it at `windows\lf\lf.exe` in this repository. If it is unavailable, the `lf` alias is not registered.
- **Visual Studio tools:** `vcvars.bat` uses `vswhere.exe` to find an installation containing the x64 C++ tools. It also checks standard Visual Studio 18 and 2022 installation paths.

Missing optional tools are reported during startup. They do not prevent CMD from opening.
