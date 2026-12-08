{...}: {
  den.aspects.git.homeManager = {
    config,
    lib,
    pkgs,
    ...
  }: {
    programs.git = {
      enable = true;

      ignores = [
        "*.env"
        "*.log"
        ".DS_Store"
        "__debug*"
        "bin"
        "scratch*"
        "settings.local.json"
        "tmp"
      ];

      settings = {
        color.branch = {
          current = "green";
          local = "blue";
          remote = "yellow";
        };

        color.status = {
          added = "cyan";
          changed = "magenta";
          untracked = "blue";
        };

        commit = {
          gpgsign = true;
        };

        core = {
          editor = "nvim";
          pager = "less -FN";
        };

        diff = {
          tool = "nvim";
        };

        difftool.nvim = {
          cmd = "nvim -d";
        };

        help = {
          autocorrect = 1;
        };

        init = {
          defaultBranch = "main";
        };

        pull = {
          rebase = true;
        };

        push = {
          autoSetupRemote = true;
        };

        url."git@github.com:" = {
          insteadOf = "https://github.com/";
        };

        user = {
          name = "Pawel Darulewski";
          email = "28163067+pdarulewski@users.noreply.github.com";
        };
      };
    };

    home.activation.createDevDirs = lib.hm.dag.entryAfter ["writeBoundary"] ''
      mkdir -p ${config.home.homeDirectory}/dev
    '';

    programs.zsh = {
      initContent = lib.mkOrder 1500 ''
        source ${./func.zsh}
      '';

      shellAliases = {
        ga = "git add";
        gaa = "git add --all";

        gst = "git status";

        gcm = "git commit -m";

        grbc = "git rebase --continue";

        gl = "git log --oneline --decorate --graph";

        gp = "git pull";
        gpom = "git pull origin main";

        gpu = "git push";
        gpuf = "git push --force-with-lease";

        gsa = "git stash --all";
        gsp = "git stash pop";
        gsd = "git stash drop";

        gcp = "git cherry-pick";
      };
    };
  };
}
