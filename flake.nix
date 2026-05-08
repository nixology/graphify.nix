{
  description = ''
    AI coding assistant skill (Claude Code, Codex, OpenCode, Cursor, Gemini CLI, and more).
    Turn any folder of code, SQL schemas, R scripts, shell scripts, docs, papers, images, or
    videos into a queryable knowledge graph. App code + database schema + infrastructure in one graph.
  '';

  inputs.flake.url = "github:nixology/flake.nix";

  inputs.graphify.url = "github:safishamsi/graphify/v0.7.10";
  inputs.graphify.flake = false;

  outputs =
    inputs: with inputs.flake.lib; mkFlake { inherit inputs; } { imports = modulesIn ./modules; };
}
