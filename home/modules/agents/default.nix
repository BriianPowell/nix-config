# Shared agent setup for Claude Code, OpenCode, Cursor and VS Code Copilot.
#
#   context.nix     generated machine context (CLAUDE.md, OpenCode AGENTS.md, machine.md)
#   guardrails.nix  agents.protect: files the agent may not read, commands it must ask about
#   (this file)     the options everything shares, ~/.claude/settings.json, and linking the
#                   shared /bootstrap command (per harness) and skills (~/.agents/skills, ~/.claude/skills)
#
# Per user: agents.enable = true;
# Overrides: agents.extraInstructions, agents.extraSkills, agents.nixConfigPath, agents.protect.*
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.agents;
in
{
  imports = [
    ./context.nix
    ./guardrails.nix
  ];

  options.agents = {
    enable = lib.mkEnableOption "generated machine context for AI agents";

    nixConfigPath = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/Code/Self/nix-config";
      description = "Where the nix-config checkout lives on this machine.";
    };

    extraSkills = lib.mkOption {
      type = lib.types.listOf lib.types.path;
      default = [ ];
      description = ''
        Skill directories (each holding a SKILL.md) linked, under their directory name, into
        ~/.agents/skills and ~/.claude/skills (see the comment below on why those two).
        Use it for skills that are personal to one account, so shared ones stay in home/opencode/.
      '';
    };

    # Fragments from guardrails.nix and this file; merged into one settings.json here.
    claudeSettings = lib.mkOption {
      inherit (pkgs.formats.json { }) type;
      default = { };
      internal = true;
      description = "Claude Code settings.json content, merged from the agents modules.";
    };
  };

  config = lib.mkIf cfg.enable {
    # Notifications use each harness's own settings: Cursor's are in its app settings,
    # Codex's in ~/.codex/config.toml (the Codex app owns it), Copilot's default is fine.
    # Claude Code's is below; iTerm2 shows it as a desktop notification and rings the bell.
    agents.claudeSettings.preferredNotifChannel = "iterm2_with_bell";

    # An earlier version added a `stop` hook to ~/.cursor/hooks.json (a file that also holds
    # hand-written hooks, so it is edited, not owned). Drop that entry. Remove this block
    # once every machine has switched.
    home.activation.agentsCursorStopHook = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      f="$HOME/.cursor/hooks.json"
      if [ -s "$f" ] && grep -q agents-notify "$f"; then
        tmp=$(mktemp)
        if ${pkgs.jq}/bin/jq '.hooks.stop = ((.hooks.stop // []) | map(select((.command // "") | contains("agents-notify") | not)))' "$f" >"$tmp"; then
          mv "$tmp" "$f"
        else
          rm -f "$tmp"
          echo "could not update $f (is it valid JSON?)" >&2
        fi
      fi
    '';

    # The commands and skills are written once (home/opencode/) and linked into every
    # harness. Skills follow the Agent Skills standard, so two locations cover every harness:
    # ~/.agents/skills is read by Codex, Cursor, OpenCode and Copilot, and Claude Code reads
    # only ~/.claude/skills (OpenCode reads both, which is harmless: same id, one skill).
    # Do not also link them into ~/.cursor/skills or ~/.config/opencode/skills: some harnesses
    # list a skill twice when two paths expose it. Commands have no shared standard, so they
    # are still linked per harness. Per-file links keep these directories real: other tools
    # install into ~/.claude/skills and ~/.cursor/skills too. Frontmatter keys a harness does
    # not know (OpenCode's `agent:`) are ignored by the others.
    home.file = {
      # A read-only store symlink: Claude's own "always allow" choices go to the project's
      # .claude/settings.local.json, not here.
      ".claude/settings.json".source = (pkgs.formats.json { }).generate "claude-settings.json" (
        {
          "$schema" = "https://json.schemastore.org/claude-code-settings.json";
        }
        // cfg.claudeSettings
      );

      ".claude/commands" = {
        source = ../../opencode/commands;
        recursive = true;
      };
      ".claude/skills" = {
        source = ../../opencode/skills;
        recursive = true;
      };
      ".cursor/commands" = {
        source = ../../opencode/commands;
        recursive = true;
      };
      ".agents/skills" = {
        source = ../../opencode/skills;
        recursive = true;
      };
    }
    // lib.listToAttrs (
      lib.concatMap (d: [
        {
          name = ".claude/skills/${baseNameOf d}";
          value.source = d;
        }
        {
          name = ".agents/skills/${baseNameOf d}";
          value.source = d;
        }
      ]) cfg.extraSkills
    );
  };
}
