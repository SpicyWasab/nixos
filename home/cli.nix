{ pkgs, ... }:

{
  # my favorite shell
  # (because i'm too lazy and don't have time to get into zsh for now)
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
      set -g editor nvim

      alias ls="eza"
      alias config="cd ~/.config/nixos"

      function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file="$tmp"
        if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
          builtin cd -- "$cwd"
        end
        rm -f -- "$tmp"
      end
    '';
    functions = {
      get-album = ''
        if test (count $argv) -lt 1
          echo "Usage: get-album <URL_YOUTUBE_MUSIC>"
          return 1
        end

        yt-dlp \
          -f "140/251" \
          -x \
          --audio-format m4a \
          --audio-quality 160K \
          -N 8 \
          --no-part \
          --retries 10 \
          --fragment-retries 10 \
          --embed-metadata \
          --embed-thumbnail \
          --convert-thumbnails jpg \
          --ppa "ThumbnailsConvertor:-vf crop='min(iw\,ih):min(iw\,ih)'" \
          --parse-metadata "%(album,playlist_title)s:%(meta_album)s" \
          --parse-metadata "%(album_artist,artist,channel,creator,uploader,playlist_uploader)s:%(meta_album_artist)s" \
          --parse-metadata "%(artist,channel,creator,uploader)s:%(meta_artist)s" \
          --parse-metadata "%(composer,artist,uploader)s:%(meta_composer)s" \
          --parse-metadata "%(genre,categories.0)s:%(meta_genre)s" \
          --parse-metadata "%(track_number,playlist_index)s:%(meta_track)s" \
          --parse-metadata "%(playlist_count,n_entries)s:%(meta_track_count)s" \
          --parse-metadata "%(disc_number,1)s:%(meta_disc)s" \
          --parse-metadata "%(disc_total,1)s:%(meta_disc_count)s" \
          --parse-metadata "%(release_year,upload_date>%Y)s:%(meta_date)s" \
          --windows-filenames \
          --no-mtime \
          --cookies ~/Musiques/yt-dlp-cookies.txt \
          -o "~/Musiques/Personal Collection/%(album,playlist_title)s - %(album_artist,playlist_uploader)s/%(track_number,playlist_index)02d - %(title)s.%(ext)s" \
          --js-runtimes "node:${pkgs.nodejs}/bin/node" \
          --extractor-args "youtubepot-bgutilscript:server_home=~/Musiques/bgutil-ytdlp-pot-provider/server" \
          --extractor-args "youtube:player_client=mweb,web_creator,web" \
          $argv[1]
        '';
      };
      plugins = [
        # my favorite prompt
        { name = "tide" ; src = pkgs.fishPlugins.tide.src; }
      ];

    };

    # for the above yt-dlp script to work with PO tokens
    xdg.configFile."yt-dlp/plugins/bgutil-ytdlp-pot-provider".source = "${pkgs.python3Packages.bgutil-ytdlp-pot-provider}/${pkgs.python3.sitePackages}";

    # neovim !
    programs.neovim = {
      enable = true;
      extraConfig = ''
        set number relativenumber
        set autoindent expandtab tabstop=2 shiftwidth=2
      '';
      extraLuaConfig = ''
        vim.lsp.enable("tinymist")

        vim.lsp.config["tinymist"] = {

          cmd = { "tinymist" },

          filetypes = { "typst" },

          settings = {

            exportPdf = "onSave"

          }

        }

        vim.api.nvim_create_user_command("OpenPdf", function()

          local filepath = vim.api.nvim_buf_get_name(0)

          if filepath:match("%.typ$") then

            local pdf_path = filepath:gsub("%.typ$", ".pdf")

            vim.system({ "open", pdf_path })

          end

        end, {})
      '';
      plugins = [
        {
          plugin = pkgs.vimPlugins.ultisnips;
          config = ''
            let g:UltiSnipsExpandTrigger       = '<Tab>'    " use Tab to expand snippets
            let g:UltiSnipsJumpForwardTrigger  = '<Tab>'    " use Tab to move forward through tabstops
            let g:UltiSnipsJumpBackwardTrigger = '<S-Tab>'  " use Shift-Tab to move backward through tabstops
          '';
        }
        {
          plugin = pkgs.vimPlugins.typst-vim;
        }
        {
          plugin = pkgs.vimPlugins.nvim-lspconfig;
        }
        {
          plugin = pkgs.vimPlugins.typst-preview-nvim;
        }
        {
          plugin = pkgs.vimPlugins.auto-pairs;
      }
      {
        plugin = pkgs.vimPlugins.rose-pine;
      }
    ];
  };

  # git (took me a while)
  programs.git = {
    enable = true;
    settings.user = {
      name  = "Wasab'";
      email = "spicywasab+github@proton.me";
    };
  };

  # starting to use nix flakes to develop
  programs.direnv.enable = true;
}
