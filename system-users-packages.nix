
{ config, lib, pkgs, ... }:

{

  # System packages
  environment.systemPackages = with pkgs; [
    dnsmasq
    gcc
    nasm
  ];

  # Groups configuration
  users.groups.nixos-conf = {};

  # Users configuration
  users.users.nit = {
    isNormalUser = true;
    description = "Nit";
    extraGroups = [ "wheel" "libvirtd" "docker" "nixos-conf" "adbusers" ];
    shell = pkgs.bash;
    home = "/home/nit";
    packages = with pkgs; [
      android-tools
      vim
      fastfetch
      brave
      discord
      thunderbird
      vscode
      libreoffice-qt
      termius
      bitwarden-desktop
      moonlight-qt
      alsa-utils
      jdk
      tree
      git
      realvnc-vnc-viewer
      nmap
      gobuster
      wordlists
      virt-viewer
      iperf
      remmina
      tcpdump
      btop
      inetutils
      pakku
      opencode
    ];
  };

  # Services and programs
  services.libinput.enable = true;
  services.openssh.enable = true;

  programs.virt-manager.enable = true;
  programs.steam.enable = true;

  virtualisation.libvirtd.enable = true;
  virtualisation.docker.enable = true;  
}

