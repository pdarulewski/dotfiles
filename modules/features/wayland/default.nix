{...}: {
  den.aspects.wayland.homeManager = {
    pkgs,
    lib,
    ...
  }: let
    lua = lib.generators.mkLuaInline;

    terminal = "ghostty";
    fileManager = "dolphin";
    menu = "wofi --show drun";
    mainMod = "SUPER";

    bind = keys: dsp: {_args = [keys (lua dsp)];};
    bindOpts = keys: dsp: opts: {_args = [keys (lua dsp) opts];};
    exec = cmd: ''hl.dsp.exec_cmd("${cmd}")'';

    curve = name: attrs: {_args = [name attrs];};
    bezier = a: b: {
      type = "bezier";
      points = [a b];
    };

    workspaceBinds = lib.concatMap (i: let
      key = toString (lib.mod i 10);
    in [
      (bind "${mainMod} + ${key}" "hl.dsp.focus({ workspace = ${toString i} })")
      (bind "${mainMod} + SHIFT + ${key}" "hl.dsp.window.move({ workspace = ${toString i} })")
    ]) (lib.range 1 10);

    mediaOpts = {
      locked = true;
      repeating = true;
    };
  in {
    wayland.windowManager.hyprland = {
      enable = true;
      configType = "lua";

      settings = {
        monitor = {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = "1.0";
        };

        # Autostart
        on = {
          _args = [
            "hyprland.start"
            (lua ''
              function()
                hl.exec_cmd("waybar")
                hl.exec_cmd("mako")

                hl.exec_cmd("firefox", { workspace = "1 silent" })
                hl.exec_cmd("ghostty", { workspace = "2 silent" })
              end'')
          ];
        };

        timer = {
          _args = [
            (lua ''
              function()
                hl.exec_cmd("hyprctl reload")
              end'')
            {
              timeout = 2000;
              type = "oneshot";
            }
          ];
        };

        env = [
          {_args = ["XCURSOR_SIZE" "24"];}
          {_args = ["HYPRCURSOR_SIZE" "24"];}
        ];

        config = {
          general = {
            gaps_in = 5;
            gaps_out = 5;
            border_size = 1;

            col = {
              active_border = {
                colors = ["rgba(33ccffee)" "rgba(00ff99ee)"];
                angle = 45;
              };
              inactive_border = "rgba(595959aa)";
            };

            resize_on_border = false;
            allow_tearing = false;
            layout = "dwindle";
          };

          decoration = {
            rounding = 5;
            rounding_power = 2;

            active_opacity = 0.96;
            inactive_opacity = 0.85;

            shadow = {
              enabled = true;
              range = 4;
              render_power = 3;
              color = lua "0xee1a1a1a";
            };

            blur = {
              enabled = true;
              size = 3;
              passes = 1;
              vibrancy = 0.1696;
            };
          };

          animations.enabled = true;

          dwindle.preserve_split = true;
          master.new_status = "master";
          scrolling.fullscreen_on_one_column = true;

          misc = {
            force_default_wallpaper = -1;
            disable_hyprland_logo = false;
          };

          input = {
            kb_layout = "us";
            kb_variant = "";
            kb_model = "";
            kb_options = "";
            kb_rules = "";
            repeat_delay = 200;

            follow_mouse = 1;
            sensitivity = 0;
            touchpad.natural_scroll = true;
          };
        };

        curve = [
          (curve "easeOutQuint" (bezier [0.23 1] [0.32 1]))
          (curve "easeInOutCubic" (bezier [0.65 0.05] [0.36 1]))
          (curve "linear" (bezier [0 0] [1 1]))
          (curve "almostLinear" (bezier [0.5 0.5] [0.75 1]))
          (curve "quick" (bezier [0.15 0] [0.1 1]))
          (curve "easy" {
            type = "spring";
            mass = 1;
            stiffness = 71.2633;
            dampening = 15.8273644;
          })
        ];

        animation = [
          {
            leaf = "global";
            enabled = true;
            speed = 10;
            bezier = "default";
          }
          {
            leaf = "border";
            enabled = true;
            speed = 5.39;
            bezier = "easeOutQuint";
          }
          {
            leaf = "windows";
            enabled = true;
            speed = 4.79;
            spring = "easy";
          }
          {
            leaf = "windowsIn";
            enabled = true;
            speed = 4.1;
            spring = "easy";
            style = "popin 87%";
          }
          {
            leaf = "windowsOut";
            enabled = true;
            speed = 1.49;
            bezier = "linear";
            style = "popin 87%";
          }
          {
            leaf = "fadeIn";
            enabled = true;
            speed = 1.73;
            bezier = "almostLinear";
          }
          {
            leaf = "fadeOut";
            enabled = true;
            speed = 1.46;
            bezier = "almostLinear";
          }
          {
            leaf = "fade";
            enabled = true;
            speed = 3.03;
            bezier = "quick";
          }
          {
            leaf = "layers";
            enabled = true;
            speed = 3.81;
            bezier = "easeOutQuint";
          }
          {
            leaf = "layersIn";
            enabled = true;
            speed = 4;
            bezier = "easeOutQuint";
            style = "fade";
          }
          {
            leaf = "layersOut";
            enabled = true;
            speed = 1.5;
            bezier = "linear";
            style = "fade";
          }
          {
            leaf = "fadeLayersIn";
            enabled = true;
            speed = 1.79;
            bezier = "almostLinear";
          }
          {
            leaf = "fadeLayersOut";
            enabled = true;
            speed = 1.39;
            bezier = "almostLinear";
          }
          {
            leaf = "workspaces";
            enabled = true;
            speed = 1.94;
            bezier = "almostLinear";
            style = "fade";
          }
          {
            leaf = "workspacesIn";
            enabled = true;
            speed = 1.21;
            bezier = "almostLinear";
            style = "fade";
          }
          {
            leaf = "workspacesOut";
            enabled = true;
            speed = 1.94;
            bezier = "almostLinear";
            style = "fade";
          }
          {
            leaf = "zoomFactor";
            enabled = true;
            speed = 7;
            bezier = "quick";
          }
        ];

        gesture = {
          fingers = 3;
          direction = "horizontal";
          action = "workspace";
        };

        device = {
          name = "epic-mouse-v1";
          sensitivity = -0.5;
        };

        bind =
          [
            (bind "${mainMod} + T" (exec terminal))
            (bind "${mainMod} + Q" "hl.dsp.window.close()")
            (bind "${mainMod} + M" (exec "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
            (bind "${mainMod} + E" (exec fileManager))
            (bind "${mainMod} + V" ''hl.dsp.window.float({ action = "toggle" })'')
            (bind "${mainMod} + SPACE" (exec menu))
            (bind "${mainMod} + P" "hl.dsp.window.pseudo()")
            (bind "${mainMod} + J" ''hl.dsp.layout("togglesplit")'')

            (bind "${mainMod} + left" ''hl.dsp.focus({ direction = "left" })'')
            (bind "${mainMod} + right" ''hl.dsp.focus({ direction = "right" })'')
            (bind "${mainMod} + up" ''hl.dsp.focus({ direction = "up" })'')
            (bind "${mainMod} + down" ''hl.dsp.focus({ direction = "down" })'')
          ]
          ++ workspaceBinds
          ++ [
            # Special workspace (scratchpad)
            (bind "${mainMod} + S" ''hl.dsp.workspace.toggle_special("magic")'')
            (bind "${mainMod} + SHIFT + S" ''hl.dsp.window.move({ workspace = "special:magic" })'')

            # Scroll through workspaces
            (bind "${mainMod} + mouse_down" ''hl.dsp.focus({ workspace = "e+1" })'')
            (bind "${mainMod} + mouse_up" ''hl.dsp.focus({ workspace = "e-1" })'')

            # Move/resize with mouse
            (bindOpts "${mainMod} + mouse:272" "hl.dsp.window.drag()" {mouse = true;})
            (bindOpts "${mainMod} + mouse:273" "hl.dsp.window.resize()" {mouse = true;})

            # Volume / brightness
            (bindOpts "XF86AudioRaiseVolume" (exec "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+") mediaOpts)
            (bindOpts "XF86AudioLowerVolume" (exec "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-") mediaOpts)
            (bindOpts "XF86AudioMute" (exec "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle") mediaOpts)
            (bindOpts "XF86AudioMicMute" (exec "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle") mediaOpts)
            (bindOpts "XF86MonBrightnessUp" (exec "brightnessctl -e4 -n2 set 5%+") mediaOpts)
            (bindOpts "XF86MonBrightnessDown" (exec "brightnessctl -e4 -n2 set 5%-") mediaOpts)

            # Requires playerctl
            (bindOpts "XF86AudioNext" (exec "playerctl next") {locked = true;})
            (bindOpts "XF86AudioPause" (exec "playerctl play-pause") {locked = true;})
            (bindOpts "XF86AudioPlay" (exec "playerctl play-pause") {locked = true;})
            (bindOpts "XF86AudioPrev" (exec "playerctl previous") {locked = true;})
          ];

        window_rule = [
          {
            # Ignore maximize requests from all apps
            name = "suppress-maximize-events";
            match.class = ".*";
            suppress_event = "maximize";
          }
          {
            # Fix some dragging issues with XWayland
            name = "fix-xwayland-drags";
            match = {
              class = "^$";
              title = "^$";
              xwayland = true;
              float = true;
              fullscreen = false;
              pin = false;
            };
            no_focus = true;
          }
          {
            name = "move-hyprland-run";
            match.class = "hyprland-run";
            move = "20 monitor_h-120";
            float = true;
          }
        ];
      };
    };
  };
}
