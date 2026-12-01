# get location of numbercolumn file
export WHERE=$(pwd)

modifykeyboard () {
	# Remove all numbers from the top line
	sed -i s/\"[0-9]*\",//g Keyboard*qml
	sed -i s/\"[0-9]*\"//g Keyboard*qml
	sed -i 's/\"\\\ /\"\\"\"\ ,/g' Keyboard*qml # fix the "/" key, broken with the previous f*ckery
	sed -i 's/extended:\ \[\];\ extendedShifted:\ \[\];//g' Keyboard*.qml
	sed -i 's/extended:\ \[\];\ extendedShifted:\ \[\]//g' Keyboard*.qml

	# Add number row
	sed -i '0,/Row {/s/Row {/NUMBERSHERE\n\tRow {/' Keyboard*.qml
	sed -i '/NUMBERSHERE/e cat $WHERE/numbercolumn' Keyboard*qml
	sed -i '/NUMBERSHERE/d' Keyboard*.qml
}

# copy the keyboard files onto a local folder
mkdir -p ~/.local/customkeyboards/
cp -a /usr/lib/lomiri-keyboard/plugins/* /home/phablet/.local/customkeyboards/

# move to parent directory
cd /home/phablet/.local/customkeyboards/

# change all keyboards except the emoji, japanese or thai keyboard
for D in ./*; do
	if [ -d "$D" ]; then
		cd "$D"
		if [ ! $(pwd) = "/home/phablet/.local/customkeyboards/emoji" ] && [ ! $(pwd) = "/home/phablet/.local/customkeyboards/ja" ] && [ ! $(pwd) = "/home/phablet/.local/customkeyboards/th" ]
			then modifykeyboard
		fi
		cd ..
	fi
done

# make the keyboard load the modified local files
mkdir -p ~/.config/systemd/user/maliit-server.service.d
cat > ~/.config/systemd/user/maliit-server.service.d/override.conf << 'EOF'
[Service]
BindPaths=/home/phablet/.local/customkeyboards:/usr/lib/lomiri-keyboard/plugins
EOF
systemctl --user daemon-reload
systemctl --user restart maliit-server
