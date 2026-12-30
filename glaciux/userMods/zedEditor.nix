{
  lib,
  config,
  ...
}: let
  cfg = config.glaciux.zed-editor;
in {
  options.glaciux.zed-editor.enable = lib.mkEnableOption "zed-editor";
  config = lib.mkIf cfg.enable {
    programs.zed-editor = {
      enable = true;
      defaultEditor = true;
      extensions = [
        "kdl"
        "git-firefly"
        "nix"
        "html"
        "typst"
        "html-snippets"
        "live-server"
        "dockerfile"
        "xml"
        "toml"
        "sql"
        "emmet"
        "codebook"
        "java"
        "lua"
      ];
      userSettings = {
        proxy = "";
        agent = {
          favorite_models = [];
          commit_message_model = {
            provider = "mistral";
            model = "codestral-latest";
            enable_thinking = false;
          };
          model_parameters = [];
        };
        edit_predictions = {
          mode = "subtle";
          provider = "codestral";
          codestral = {
            model = "codestral-latest";
          };
        };
        agent_servers = {
          mistral-vibe = {
            favorite_config_option_values = {
              model = [
                "mistral-5-0-nano"
                "mistral-5-0-flash"
              ];
            };
            default_config_options = {
              mode = "smart-approve";
              thinking = "high";
              model = "mistral-5-0-flash";
            };
            type = "registry";
          };
        };
        terminal = {
          shell = "system";
        };
        cli_default_open_behavior = "existing_window";
        search = {
          button = false;
        };
        autosave = "on_focus_change";
        auto_update = false;
        bottom_dock_layout = "full";
        buffer_font_family = "Iosevka Nerd Font";
        buffer_font_size = 18;
        buffer_font_weight = 400;
        buffer_line_height = "standard";
        ui_font_family = "Iosevka Nerd Font";
        ui_font_size = 18;
        ui_font_weight = 400;
        close_panel_on_toggle = true;
        code_lens = "on";
        diff_view_style = "unified";
        disable_ai = false;
        drop_target_size = 0.5;
        rounded_selection = false;
        gutter = {
          bookmarks = false;
          breakpoints = true;
          folds = false;
          min_line_number_digits = 0;
          runnables = true;
        };
        minimap.show = "never";
        tab_bar = {
          show = true;
          show_nav_history_buttons = false;
          show_pinned_tabs_in_separate_row = true;
          show_tab_bar_buttons = false;
        };
        tabs.show_close_button = "hidden";
        drag_and_drop_selection.enabled = false;
        toolbar = {
          breadcrumbs = false;
          selections_menu = false;
          quick_actions = false;
        };
        extend_comment_on_newline = false;
        focus_follows_mouse = {
          enabled = true;
          debounce_ms = 0;
        };
        diagnostics.inline.enabled = true;
        git.inline_blame = {
          show_commit_summary = true;
          location = "status_bar";
        };
        icon_theme = {
          dark = "Zed (Default)";
          light = "Zed (Default)";
          mode = "system";
        };
        inlay_hints = {
          show_background = true;
          show_other_hints = true;
          show_value_hints = true;
          show_type_hints = true;
          enabled = true;
        };
        journal.hour_format = "hour24";
        scroll_beyond_last_line = "vertical_scroll_margin";
        semantic_tokens = "combined";
        document_folding_ranges = "on";
        soft_wrap = "editor_width";
        theme = {
          mode = "system";
          light = "Noctalia Light";
          dark = "Noctalia Dark";
        };
        title_bar.show_sign_in = false;
        window_decorations = "server";
        vim_mode = true;
        which_key = {
          enabled = true;
          delay_ms = 500;
        };
        project_panel = {
          button = false;
          entry_spacing = "standard";
          git_status = false;
          hide_root = true;
          indent_size = 12;
          file_icons = false;
        };
        collaboration_panel.button = false;
        git_panel = {
          dock = "right";
          tree_view = true;
          commit_editor = "collapsed";
          show_count_badge = true;
        };
        outline_panel.button = false;
        calls.mute_on_join = true;
        completion_menu_item_kind = "symbol";
        completion_menu_scrollbar = "auto";
        completions.words = "enabled";
        text_rendering_mode = "grayscale";
        markdown_preview = {
          code_font_family = "Iosevka Nerd Font Mono";
          font_family = "Iosevka Nerd Font";
        };
        indent_guides = {
          enabled = true;
          line_width = 5;
          active_line_width = 10;
          coloring = "indent_aware";
          background_coloring = "indent_aware";
        };
        languages = {
          Java = {
            colorize_brackets = false;
            inlay_hints = {
              enabled = false;
              show_background = false;
            };
            format_on_save = "on";
          };
          JavaScript = {
            format_on_save = "on";
          };
          C = {
            format_on_save = "on";
          };
          Nix = {
            format_on_save = "on";
            formatter = {
              external = {
                command = "alejandra";
              };
            };
            language_servers = [
              "!nil"
              "nixd"
            ];
          };
          ${"Shell Script"} = {
            format_on_save = "on";
            formatter = {
              external = {
                arguments = [
                  "--filename"
                  "{buffer_path}"
                  "--indent"
                  "4"
                ];
                command = "shfmt";
              };
            };
          };
        };
        lsp = {
          tinymist = {
            initialization_options = {
              preview = {
                background = {
                  enabled = true;
                };
              };
            };
            settings = {
              formatterMode = "typstyle";
            };
          };
        };
      };
    };
  };
}
