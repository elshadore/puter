# 🖥️ Portable Puter 🖥️
My dotfiles/configuration.nix repo. This should be easy to install and get up and running. Here is a list of the contents of this repo.

## 🤖 [ASTACK: Adam's Full-Stack Agentic Dark-Factory Workflow](./ASTACK.md)
Infinite productivity. Escape the permanent underclass and consume bajillions of tokens with the world's most *powerful* agentic workflow. 🚀🚀🚀

## 🧙️ [Nix OS Config](./nix)
A full nixos config, containing configuration for the entire system. A root `configuration.nix` can be placed in `/etc/nixos/configuration.nix`.

```nix
{ config, pkgs, ... }:

{ imports = [ ./hardware-configuration.nix /home/adam/puter/nix/configuration.nix ]; }
```

This will install and linkup the entire system.

## 🐒 [Misc Config](./config/)
A collection of miscellaneous config files to be symlinked with [linkup.nix](./nix/linkup.nix).
- dunst
- emacs
- gdb
- hypr (hyprland + hyprpaper)
- quickshell
- rofi

## 🧻 [Scriptz](./scriptz/)
Some miscellaneous system scriptz. The scriptz directory enabled in the path.

## 🎨 [Wallpapers](./pape)
All the coolest wallpapers known to man.

## 🎮 [Game Saves](./saves)
Some game saves I want to keep around.

## 🚮 [Trash](./trash0)
A bunch of current legacy scripts and configs. Most of this stuff should probably just be deleted.
