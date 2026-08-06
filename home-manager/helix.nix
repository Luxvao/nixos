{ pkgs, ... }:

{
  programs.helix = {
    enable = true;
    defaultEditor = true;

    languages = {
      language-server.csls = {
        command = "${pkgs.csharp-ls}/bin/csharp-ls";
      };

      language = [{
        name = "c-sharp";
        scope = "source.cs";
        file-types = ["cs" "csproj"];
        language-servers = [ "csls" ];
      }];
    };

    settings = {
      theme = "nord";

      editor = {
        line-number = "relative";

        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };
      };

      keys.normal = {
        space.n = [ "move_prev_word_start" "move_next_word_end" ":echo PHANDLE = %{selection}" ":g %sh{grep -n \"phandle = <%{selection}>;\" %{buffer_name} | sed \'s/:.*//\'}" ];
      };
    };
  };
}
