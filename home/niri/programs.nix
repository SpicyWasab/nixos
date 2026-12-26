{ ... }:

{
  imports = map (name: ../programs/${name})[
    "kitty.nix"
    "luciole.nix"
  ];
}
