AFAIK, There is no simple way in Linux(GNOME) and home-manager combinations. See GH-968 and GH-1123 for detail.
My current conclusion is below.

- Use chrome. Not to select epiphany, floorp for now
- Use chrome profile to keep the login state. It is useful for apps like YouTube Music
- Manually setup the required PWA in all GNOME environments
- Don't use home-manager dconf module for `auto-move-windows` and `dash-to-dock` for PWA desktop apps. It including profile number. Hard to manage in multiple devices in one config

This is not an ideal state. I may change the decision if I find better way.
