{ ... }:

{
  security.sudo.extraConfig = ''
    Defaults pwfeedback
    Defaults insults
    Defaults lecture = never
    Defaults passwd_tries = 3
    Defaults passwd_timeout = 5
    Defaults timestamp_timeout = 10
    Defaults env_reset
    Defaults use_pty
  '';
}
