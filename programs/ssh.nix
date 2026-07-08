{
  enable = true;
  enableDefaultConfig = false;
  settings = {
    "*" = {
      ForwardAgent = false;
      AddKeysToAgent = "no";
      Compression = false;
      ServerAliveInterval = 0;
      ServerAliveCountMax = 3;
      HashKnownHosts = false;
      UserKnownHostsFile = "~/.ssh/known_hosts";
      ControlMaster = "no";
      ControlPath = "~/.ssh/master-%r@%n:%p";
      ControlPersist = "no";
    };
    "unilogin" = {
      HostName = "unicorn-login-02.coecis.cornell.edu";
      User = "nbl25";
      IdentityFile = "~/.ssh/id_ed25519_cornell";
      AddKeysToAgent = "yes";
    };
    "unicompute" = {
      HostName = "monakhova-compute-01";
      User = "nbl25";
      IdentityFile = "~/.ssh/id_ed25519_cornell";
      ProxyJump = "unilogin";
    };
  };
}
