#!/usr/bin/env fish

if not test -d ~/.local/bin
mkdir -p ~/.local/bin
end

if not contains ~/.local/bin $PATH
if test $SHELL = "/bin/bash"
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
else if test $SHELL = "/bin/zsh"
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
end
end

switch $argv[1]
case "--help" "-h"
    echo "--install or -i: Install the script to ~/.local/bin"
    echo "--uninstall or -u: Uninstall the script from ~/.local/bin"
    echo "--help or -h: Show this help message"
    echo "To use the script, run it without any arguments"
    exit
case "--install" "-i"
    if not test -d ~/.local/bin
    mkdir -p ~/.local/bin
    end
    if not contains ~/.local/bin $PATH
    if test $SHELL = "/bin/bash"
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
    else if test $SHELL = "/bin/zsh"
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
    end
    end
    set path (status current-filename)
    if cp $path ~/.local/bin/shellcuts
    chmod +x ~/.local/bin/shellcuts
    echo "Script installed. Run 'shellcuts' to use it."
    else
    echo "ERROR"
    end
    exit
case "--uninstall" "-u"
    set path (status current-filename)
    if test -f ~/.local/bin/shellcuts
    rm ~/.local/bin/shellcuts
    echo "shellcuts uninstalled."
    else
    echo "shellcuts is not installed."
    end
    exit
end

echo "Shellcuts"
echo "---"
echo "1. Make a shortcut"
echo "2. List shortcuts"
echo "3. Remove a shortcut"
echo "q. Quit"
read -P "Choose an option: " option
if test -z "$option"
    echo "No option selected. Exiting."
    exit
end
switch $option
    case 1
        read -P "Do you want to create a shortcut with a command or a scriptfile? (c/s): " choice
        if test "$choice" = "c"
            read -P "Enter the command: " command
            read -P "Enter the shortcut name: " name
            set name "@$name"
            if test -z "$command"
                echo "No command entered."
                exit
            end
            if test -z "$name"
            echo "No shortcut name entered."
            exit
            end
            if test -f ~/.local/bin/$name
                read -P "Shortcut with this name already exists. Do you want to overwrite it? (y/n): " over
                if test "$over" = "y"
                    if echo "$command" > ~/.local/bin/$name
                        chmod +x ~/.local/bin/$name
                        read -P "Do you want to test the shortcut now? (y/n): " test
                        if test "$test" = "y"
                        $name
                        else
                        echo "Shortcut created."
                        exit
                        end
                    else
                    echo "ERROR"
                    exit
                    end
                else
                echo "Shortcut creation cancelled."
                exit
                end
            else
                if echo "$command" > ~/.local/bin/$name
                    chmod +x ~/.local/bin/$name
                    read -P "Do you want to test the shortcut now? (y/n): " test
                    if test "$test" = "y"
                        $name
                    else
                    echo "Shortcut created."
                    exit
                    end
                else
                echo "ERROR"
                exit
                end
            end
        else if test "$choice" = "s"
            read -P "Enter the script file path: " script
            read -P "Enter the shortcut name: " name
            set name "@$name"
            if test -z "$script"
            echo "No script file path entered."
            exit
            end
            if test -z "$name"
            echo "No shortcut name entered."
                exit
            end
            if not test -f $script
            echo "Script file does not exist."
            exit
            end
            if test -f ~/.local/bin/$name
                read -P "Shortcut with this name already exists. Do you want to overwrite it? (y/n): " over1
                if test "$over1" = "y"
                    if cp $script ~/.local/bin/$name
                        chmod +x ~/.local/bin/$name
                        read -P "Do you want to test the shortcut now? (y/n): " test1
                        if test "$test1" = "y"
                        $name
                        else
                        echo "Shortcut created successfully."
                        exit
                        end
                    else
                    echo "ERROR"
                    exit
                    end
                else
                echo "Shortcut creation cancelled."
                exit
                end
            else
                if cp $script ~/.local/bin/$name
                    chmod +x ~/.local/bin/$name
                    read -P "Do you want to test the shortcut now? (y/n): " test
                    if test "$test" = "y"
                        $name
                    else
                    echo "Shortcut created."
                    exit
                    end
                else
                echo "ERROR"
                exit
                end
            end
        else
            echo "Invalid choice. Exiting."
            exit
        end
    case 2
        echo "Shortcuts:"
        set output (find ~/.local/bin -maxdepth 1 -type f -name '@*' 2>/dev/null)
        echo (basename "$output")
        if test -z "$output"
            echo "No shortcuts found."
        end
    case 3
        echo "Shortcuts:"
        set output (find ~/.local/bin -maxdepth 1 -type f -name '@*' 2>/dev/null)
        echo (basename "$output")
        if test -z "$output"
            echo "No shortcuts found."
        end
        read -P "Enter the shortcut name to remove: " name
        if test -z "$name"
            echo "No shortcut name entered."
            exit
        end
        if test -f ~/.local/bin/$name
            rm ~/.local/bin/$name
            echo "Shortcut removed."
        else
            echo "Shortcut not found."
        end
    case "q"
        echo "Exiting."
        exit
    case "*"
        echo "Invalid option. Exiting."
        exit
    end

