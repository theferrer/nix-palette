# `re-init`: sets up the current project for the reverse-engineering tools:
#
#   .mcp.json        rea, reva, pyghidra, r2 and ghidra (GhidraMCP) servers;
#                    reva-gui only when asked for
#   .claude/skills/  REA's reverse-engineer-anything skill, copied in (it is
#                    what `rea-agents setup` would install globally)
#
# Project-scoped, like game-art-init: none of it loads in sessions that have
# nothing to do with RE. Servers are referenced by command name, not store
# path, so the files can be committed. Existing entries are merged into, never
# replaced.
{
  writeShellApplication,
  jq,
  rea,
}:
let
  ports = import ../ghidra-re/ports.nix;
in
writeShellApplication {
  name = "re-init";
  runtimeInputs = [ jq ];
  text = ''
    # reva-gui is not in the default set: it only answers while the Ghidra GUI
    # is open, and the headless reva covers the same tools without it.
    all=(rea reva pyghidra r2 ghidra skill)

    usage() {
      echo "usage: re-init [--force] [rea|reva|reva-gui|pyghidra|r2|ghidra|skill]..."
      echo
      echo "Sets up this project (default: ''${all[*]}):"
      echo "  rea       REA, Ghidra/Rizin/objdump as its engines        (stdio)"
      echo "  reva      ReVa, headless: starts its own Ghidra             (stdio)"
      echo "  pyghidra  pyghidra-mcp, headless, project in .re/pyghidra  (stdio)"
      echo "  r2        r2mcp, radare2                                    (stdio)"
      echo "  ghidra    GhidraMCP bridge to the Ghidra GUI on :${toString ports.ghidra-mcp}     (stdio)"
      echo "  reva-gui  ReVa inside the Ghidra GUI on :${toString ports.reva}; opt-in          (http)"
      echo "  skill     REA's skill, copied into ./.claude/skills"
      echo "Entries already present are left alone unless --force is given."
    }

    force=0
    wanted=()
    for arg in "$@"; do
      case "$arg" in
        -h | --help) usage; exit 0 ;;
        -f | --force) force=1 ;;
        rea | reva | reva-gui | pyghidra | r2 | ghidra | skill) wanted+=("$arg") ;;
        *) echo "re-init: unknown item '$arg'" >&2; usage >&2; exit 1 ;;
      esac
    done
    [ ''${#wanted[@]} -gt 0 ] || wanted=("''${all[@]}")

    definition() {
      case "$1" in
        rea) echo '{"type":"stdio","command":"rea","args":["mcp"]}' ;;
        reva) echo '{"type":"stdio","command":"mcp-reva"}' ;;
        pyghidra) echo '{"type":"stdio","command":"pyghidra-mcp","args":["--project-path",".re/pyghidra"]}' ;;
        r2) echo '{"type":"stdio","command":"r2mcp"}' ;;
        ghidra) echo '{"type":"stdio","command":"ghidra-mcp"}' ;;
        reva-gui) echo '{"type":"http","url":"http://127.0.0.1:${toString ports.reva}/mcp/message"}' ;;
      esac
    }

    # load FILE: prints its JSON, or {} when it does not exist yet.
    load() {
      if [ -e "$1" ]; then
        jq -e . "$1" || { echo "re-init: $1 is not valid JSON; not touching it" >&2; exit 1; }
      else
        echo '{}'
      fi
    }

    mcp=.mcp.json
    mcp_config=""
    case " ''${wanted[*]} " in
      *" rea "* | *" reva "* | *" reva-gui "* | *" pyghidra "* | *" r2 "* | *" ghidra "*)
        mcp_config=$(load "$mcp") || exit 1
        ;;
    esac

    for item in "''${wanted[@]}"; do
      case "$item" in
        skill)
          dest=.claude/skills/reverse-engineer-anything
          if [ -e "$dest" ] && [ "$force" = 0 ]; then
            echo "kept     skill (already in $dest)" >&2
          else
            rm -rf "$dest"
            mkdir -p .claude/skills
            # A copy, not a store link: it survives garbage collection and
            # can be committed with the project.
            cp -r --no-preserve=mode ${rea}/share/rea/skills/reverse-engineer-anything "$dest"
            echo "added    skill" >&2
          fi
          ;;
        *)
          if [ "$force" = 0 ] && jq -e ".mcpServers[\"$item\"] != null" <<< "$mcp_config" > /dev/null; then
            echo "kept     $item (already in $mcp)" >&2
          else
            mcp_config=$(jq --argjson v "$(definition "$item")" ".mcpServers[\"$item\"] = \$v" <<< "$mcp_config")
            echo "added    $item" >&2
          fi
          ;;
      esac
    done

    echo
    if [ -n "$mcp_config" ]; then
      printf '%s\n' "$mcp_config" > "$mcp"
      echo "Wrote $PWD/$mcp. Claude Code asks to approve project servers on first use."
    fi
    case " ''${wanted[*]} " in
      *" pyghidra "*) echo "pyghidra-mcp keeps its Ghidra project in .re/pyghidra; consider adding .re/ to .gitignore." ;;
    esac
    case " ''${wanted[*]} " in
      *" ghidra "* | *" reva-gui "*) echo "ghidra and reva-gui answer only while 'ghidra' (the GUI) is open with the program loaded." ;;
    esac
  '';

  meta.description = "Set up the current project's MCP servers and skill for the reverse-engineering tools";
}
