# Jonuk OS — Research Notes

## LiveCD Build
- live-build hook semantics: chroot vs binary hooks, ordering guarantees
- Plymouth theme packaging path and plymouthd.conf placement
- GRUB theme install path under /usr/share/grub/themes and theme.txt syntax

## Calamares
- Branding directory layout: qss, welcome image, product.conf
- Python module API for partition/users/summary
- Qt Quick capabilities and limitations inside Calamares
- post-install flow and chroot environment limitations

## Qt / Wayland Desktop
- Qt Quick 3D blur/backdrop options and performance implications
- Fractional scaling and XWayland compatibility
- Screen capture and accessibility restrictions on Wayland
- Theme packaging: xsettingsd/GTK/Qt6 theming consistency

## Wine/Proton/DXVK
- App category verb checklists
- Proton prefix vs Wineprefix differences
- DXVK HUD/debug env vars
- Steam ProtonGE vs standalone Proton naming

## PipeWire/systemd
- Default session latency and xrun behavior
- systemd user unit packaging inside live image
- NetworkManager dispatcher and post-install networking
