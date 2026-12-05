{ ... }:

{
  services = {
    # Enable sound with pipewire
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };

  # Scheduling (used by PulseAudio and Pipewire)
  security.rtkit.enable = true;
}
