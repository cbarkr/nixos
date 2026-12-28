# NixOS #

## Goals ##

- Declarative, version-controlled, and repeatable deployments
- Cohesion between hosts
- Learn something new!

## Layout ##

```
.
├── flake.lock # Lockfile for dependencies in `flake.nix`
├── flake.nix  # Entrypoint and dependencies
├── hosts      # Host-specific configuration
├── modules    # NixOS/system/shared configurations
└── users      # User-specific configuration
```

## Hosts ##

1. **[`brick`](./hosts/brick)**: My *brick*-of-a-laptop, an ASUS ROG Strix G531GT
2. **[`thinkpad`](./hosts/thinkpad)**: My *thinkpad* T480

## Users ##

1. **[`callum`](./users/callum)**: Me!

## Installation


> [!WARNING]
> Back up your important files (e.g. `/home`) first!

1. Create a live USB from a [NixOS installer ISO](https://nixos.org/download/#nixos)
2. Boot into the live USB from the target host
3. Partition the target disk:

```shell
# Define some helpful variables
$ DISK=/dev/nvme0n1 # /dev/sda for SATA drives
$ BOOT_PART="${DISK}p1" # "${DISK}1" for SATA drives
$ ROOT_PART="${DISK}p2" # "${DISK}2" for SATA drives

# Create 1 GiB EFI System Partition
$ sudo parted "$DISK" --script mklabel gpt
$ sudo parted "$DISK" --script mkpart ESP fat32 1MiB 1025MiB
$ sudo parted "$DISK" --script set 1 esp on

# Create root partition with remaining space
$ sudo parted "$DISK" --script mkpart primary 1025MiB 100%

# Inform the OS of partition table changes
$ sudo partprobe "$DISK"
```

4. Format the EFI system partition:

```shell
$ sudo mkfs.fat -F 32 -n EFI "$BOOT_PART"
```

5. Encrypt and format the root partition:

```shell
# Encrypt the root partition
$ sudo cryptsetup luksFormat --type luks2 "$ROOT_PART"

# Define some helpful variables
$ LUKS_UUID=$(sudo cryptsetup luksUUID "$ROOT_PART")
$ LUKS_DISK="luks-${LUKS_UUID}"

# Decrypt the root partition
$ sudo cryptsetup open $ROOT_PART $LUKS_DISK

# Format the root partition
$ sudo mkfs.ext4 -L nixos "/dev/mapper/$LUKS_DISK"
```

6. Mount the partitions:

```shell
$ sudo mount /dev/mapper/$LUKS_DISK /mnt
$ sudo mkdir -p /mnt/boot
$ sudo mount -o umask=0077 $BOOT_PART /mnt/boot
```

7. Generate the NixOS hardware configuration:

```shell
$ sudo nixos-generate-config --root /mnt
```

8. Configure the flake:

```shell
# Copy hardware configuration outside of NixOS root
$ sudo cp /mnt/etc/nixos/hardware-configuration.nix /mnt/etc

# Remove default NixOS root
$ sudo rm -rf /mnt/etc/nixos

# Clone flake into NixOS root
$ sudo git clone https://github.com/cbarkr/nixos.git /mnt/etc/nixos

# Configure host
$ sudo mkdir -p /mnt/etc/nixos/hosts/<hostname>
$ sudo cat <<EOF > /mnt/etc/nixos/hosts/<hostname>/default.nix
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/common
    # Add wireless / nvidia modules as necessary
    ../../users/<username>
  ];

  networking.hostName = "<hostname>";

  system.stateVersion = "26.05";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
  };
}
EOF
$ sudo mv /mnt/etc/hardware-configuration.nix /mnt/etc/nixos/hosts/<hostname>
```

> [!NOTE]
> Assuming that:
> 1. `<username>` *has* already been configured (e.g. [`callum`](./users/callum/))
> 2. `<hostname>` *has not* yet been configured (i.e. not [`brick`](./hosts/brick/) or [`thinkpad`](./hosts/thinkpad/))

9. Add the host to the `nixosConfigurations` block in [`flake.nix`](./flake.nix):

```diff
+        <hostname> = nixpkgs.lib.nixosSystem {
+          inherit system;
+
+          modules = [
+            ./hosts/<hostname>
+
+            home-manager.nixosModules.home-manager
+
+            { nixpkgs.overlays = [ nur.overlays.default ]; }
+          ];
+        };
```

10. Install the flake:

```shell
$ sudo nixos-install --no-root-passwd --flake /mnt/etc/nixos#<hostname>
```

11. Enter the installed NixOS to configure passwords:

```shell
# Change root
$ sudo nixos-enter --root /mnt

# Disable root password
$ passwd -l root

# Set user password
$ passwd <username>

# Exit
$ exit
```

12. Reboot into the installed system:

```shell
$ sudo reboot
```

## Upgrade

```shell
$ sudo nixos-rebuild switch
```
