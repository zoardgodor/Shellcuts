# Shellcuts

## You need fish to use this script:

## Installing Fish
Debian:
```bash
sudo apt install fish
```

Fedora:
```bash
sudo dnf install fish
```

Arch Linux:
```bash
sudo pacman -S fish
```

## Usage:

Make it executable:
```bash
chmod +x shellcuts.fish
```

Execute:
```bash
./shellcuts.fish
```

After this, the script will ask what you would like to do. These will be the options:

1. Make a shortcut

2. List shortcuts

3. Remove a shortcut

## Make a shortcut

It will ask whether you want to create a shortcut for a command or a script file. If you choose a command (e.g., `sudo apt update && sudo apt full-upgrade`), it will prompt you to enter it. If you select a script file, it will ask for the path to that file (e.g., a .sh or .fish file, or other types) Just ensure it is a valid file.

Next, it asks for the name of the shortcut. It checks whether it already exists. If so, it can be overwritten. You can provide any name (e.g., "update").

Next, install the shortcut. You can also test it.

## Afterward, the shortcut can be run using the @ prefix followed by the name. E.g., @update

## List shortcuts:

This lists the installed shortcuts.

## Remove a shortcut:

This lists the installed shortcuts.
You select one from the list and type in its name (including the @ prefix) (For example, @update) And it will then delete it.

## Arguments:

## --help or -h
Shows a help message.

## --install or -i:
Install the script to ~/.local/bin
After that, you can simply use it from the terminal with the shellcuts command.

## --uninstall or -u:
Uninstall the script from ~/.local/bin

## Future plans:

Shortcut automation

## About:
This code was written by Zoárd Gódor