# Programming-related packages
# (maybe put each language in it's own file later ? would allow to modify zed and nvim configs per language as well)

{ package, pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
      # Javascript, my favourite scripting language ngl
      nodejs

      # OCaml !
      ocamlPackages.utop # vive la m2i
      ocaml # just ocaml...
      ocamlPackages.ocaml-lsp
      dune_3 # projet de PRG1

      # C
      gcc # can't believe I never installed it here. C btw

      # Nix
      nixd # nix language server !
      nil # also a nix language server

      # LaTeX (vive la prépa, le TIPE, et peut-être un jour la recherche)
      (texlive.combine { inherit (texlive) scheme-basic minted upquote standalone preview; })

      # Typst (seems interesting, maybe I should take class notes with it instead of obsidian ?)
      typst
      tinymist
    ];
}
