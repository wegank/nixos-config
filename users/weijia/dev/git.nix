{
  pkgs,
  owner,
  ...
}:

{
  home = {
    packages = with pkgs; [ git-filter-repo ];
  };

  programs = {
    gh = {
      enable = true;
      settings = {
        version = "1";
      };
    };

    git = {
      enable = true;
      package = pkgs.gitFull;
      settings = {
        user.name = owner.fullName;
        user.email = owner.gitEmail;
      };
    };

    gpg = {
      enable = true;
    };
  };
}
