{
  enable = true;
  settings = {
    command_timeout = 1000;
    directory = {
      truncate_to_repo = false;
      truncation_length = 0;
      style = "bold yellow";
    };
    shell = {
      disabled = false;
      bash_indicator = "bash";
      fish_indicator = "fish";
      powershell_indicator = "PS";
      elvish_indicator = "elvish";
      tcsh_indicator = "tcsh";
      xonsh_indicator = "xonsh";
      style = "bold green";
    };
  };
}
