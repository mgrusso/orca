# Orca OS Custom Management Recipes
# Powering 'ujust orca-*' commands

# Configure the active Orca OS release channel (e.g. '0.4', '0.3' or 'latest')
orca-release-channel channel="":
    #!/usr/bin/env bash
    orca-release-channel "{{channel}}"

# Switch desktop color scheme synchronously between Catppuccin Mocha ('dark') and Latte ('light')
orca-theme theme="":
    #!/usr/bin/env bash
    orca-theme "{{theme}}"

# Launch the Orca OS interactive welcome tour and onboarding wizard
orca-welcome:
    #!/usr/bin/env bash
    orca-welcome &

# Lock the current desktop session via Noctalia (Super + Shift + L)
orca-lock:
    #!/usr/bin/env bash
    orca-lock

# Update the boot initramfs so the Orca bootsplash theme displays on startup
orca-bootsplash:
    #!/usr/bin/env bash
    echo "Configuring Orca bootsplash kernel arguments and initramfs..."
    rpm-ostree kargs --append-if-missing="rhgb" --append-if-missing="quiet"
    rpm-ostree initramfs --enable
    echo "✨ Done! Reboot your system to see the Orca bootsplash at startup."



# Set wallpaper and synchronize Niri focus ring accent color
orca-wallpaper-sync target="random":
    #!/usr/bin/env bash
    orca-wallpaper-sync "{{target}}"

# Update the entire system: base OS image, Flatpaks, Homebrew and Distrobox containers
orca-update:
    #!/usr/bin/env bash
    orca-update

# Roll back to the previous OS deployment from before the last update
orca-rollback:
    #!/usr/bin/env bash
    orca-rollback

# Pin current deployment to permanently protect it from being pruned by future updates
orca-pin action="pin" index="0":
    #!/usr/bin/env bash
    orca-pin "{{action}}" "{{index}}"

# Reset desktop configurations (Niri, Noctalia, Ghostty, Hyprland, Fastfetch) to default settings
orca-clean:
    #!/usr/bin/env bash
    orca-clean

# Launch or create an isolated development container (e.g. 'elixir', 'fedora', 'arch', 'rust')
orca-dev-box profile="":
    #!/usr/bin/env bash
    orca-dev-box "{{profile}}"

# Install curated Flatpak application bundles ('dev', 'social', 'office', 'creative', 'gaming', 'all')
orca-apps bundle="":
    #!/usr/bin/env bash
    orca-apps "{{bundle}}"

# Install the complete Linux gaming stack (Steam, Heroic, Protontricks, MangoHud)
orca-gaming:
    #!/usr/bin/env bash
    orca-apps "gaming"

install-gaming:
    #!/usr/bin/env bash
    orca-apps "gaming"

# Configure battery charge limit for longevity on laptops (e.g. 80)
orca-battery-limit threshold="":
    #!/usr/bin/env bash
    orca-battery-limit "{{threshold}}"

# Toggle or adjust Wayland Night Light / Blue Light Filter
orca-nightlight action="toggle":
    #!/usr/bin/env bash
    orca-nightlight "{{action}}"

# Toggle hardware-bound LUKS auto-unlock via TPM2 security chip
orca-tpm2:
    #!/usr/bin/env bash
    if ujust --list 2>/dev/null | grep -q "toggle-tpm2"; then
        ujust toggle-tpm2
    else
        echo "TPM2 auto-unlock is managed via systemd-cryptenroll (toggle-tpm2 recipe not found)."
        exit 1
    fi

# Restart PipeWire and WirePlumber audio services in case of sound or microphone issues
orca-fix-audio:
    #!/usr/bin/env bash
    echo "Restarting PipeWire and WirePlumber..."
    systemctl --user restart pipewire pipewire-pulse wireplumber
    echo "✨ Audio subsystem successfully restarted."

# Display Orca OS system and hardware information
orca-info:
    #!/usr/bin/env bash
    if [ -f /etc/orca-release ]; then
        echo "🐋 Orca OS Version: $(cat /etc/orca-release)"
        echo "──────────────────────────────────────────────"
    fi
    if command -v fastfetch >/dev/null 2>&1; then
        fastfetch
    else
        hostnamectl
    fi
