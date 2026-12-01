# Remove the custom keyboard files
rm -rf /home/phablet/.local/customkeyboards

# Remove the custom systemd stuff
rm ~/.config/systemd/user/maliit-server.service.d/override.conf

# Reload the keyboard
systemctl --user daemon-reload
systemctl --user restart maliit-server
