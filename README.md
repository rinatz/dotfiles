<div align="center">
    <img src="dotfiles-logo.png">
</div>

## Install

The files are deployed with [mise](https://mise.jdx.dev/dotfiles.html) 2026.12.16 or later.
If mise is already installed, run `mise self-update` instead of the first command.

    $ curl https://mise.run | sh
    $ ~/.local/bin/mise bootstrap --from https://github.com/rinatz/dotfiles.git --from-dir ~/.dotfiles --only dotfiles --force-dotfiles

This clones the repository to `~/.dotfiles` and links each file into the home
directory. Existing files are moved to `~/.local/state/mise/dotfiles-backups`.

## Update

    $ git -C ~/.dotfiles pull
    $ mise dot apply

Edit the files in place: they are links, so `git -C ~/.dotfiles diff` shows the
changes. To add a file, run `mise dot add <file>`. To remove one from every
machine, delete it here and set its `[dotfiles]` entry to `{ mode = "absent" }`.

## Git settings

Shared settings are in `.config/git/config`. Settings for one machine, such as
your name, email and credential helper, go to `~/.gitconfig`, which is not in
this repository and takes precedence:

    $ git config --global user.name "<name>"
    $ git config --global user.email "<email>"

Set the credential helper for the OS:

    # WSL
    $ git config --global credential.helper '/mnt/c/Program\ Files/Git/mingw64/bin/git-credential-manager.exe'

    # macOS
    $ git config --global credential.helper osxkeychain

## License

This is free and unencumbered software released into the public domain.

## Third-party licenses

### dotfiles-logo

https://github.com/jglovier/dotfiles-logo

    The MIT License (MIT)

    Copyright (c) [2015] [Joel Andrew Glovier]

    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE.
