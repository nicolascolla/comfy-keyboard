# comfy-keyboard

Simple patch to improve the appearance of the Ubuntu Touch keyboard.

![](demo.png)

### How to run

[Enable ssh](https://docs.ubports.com/en/latest/userguide/advanceduse/ssh.html) or [enable developer mode](https://docs.ubports.com/en/latest/userguide/advanceduse/adb.html). **This is important!** If something goes wrong and your keyboard stops working, you may lose access to your device. You need a plan B in case that happens.

Download all the files from this repository (if you don't know how to do that, you probably shouldn't use it) and place them somewhere on your device. Then run the script. If your device is running 24.04 (noble):

```
$ cd noble
$ bash run.sh
```

The script should do its job in radio silence. Verify that the new keyboard is working properly.

The newest version of the script no longer modifies the original keyboard files in the device's root directory. Instead, the keyboard loads a local, modified copy of them. If your device is running 20.04 (focal) or 16.04 (xenial), it will directly modify the contents of your root directory. In that case, you'll need to run the script as root and reboot to see your changes:

```
$ sudo su
# cd focal
# bash run.sh
# reboot
```

If nothing has gone wrong, you should have a keyboard with smaller keys and a comfortable top row with numbers. The modifications may be overwritten by a system update. If that happens, repeat the process.

If you can't see your keyboard or something has gone wrong...

### How to revert

Run the restore script (as root if on focal or xenial).

```
$ cd noble
$ bash restore.sh
```

### [N-O-W-A-R-R-A-N-T-Y RANT]

Consider this to be **experimental and highly unstable**. Your system is normally in read-only mode. The older versions of this script remount your filesystem as read-write and modify some files. **It could break anytime soon**. Back up your data regularly and assume you might have to ssh into your device (or worse) to fix your stuff in the future (you listened to me and enabled ssh, right? Right?).
