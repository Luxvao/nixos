{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "luxvoo.me@gmail.com";
        name = "Bor Grofelnik";
      };
    };

    settings = {
      credential.helper = "!gh auth git-credential";
    };
  };
}
