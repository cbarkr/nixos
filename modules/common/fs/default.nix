{ ... }:

{
  fileSystems."/boot".options = [
    "fmask=0077"
    "dmask=0077"
  ];
}
