# Simple Windows Backup

A free Windows backup script by **Computer Computer Computer**.

Website: https://computercomputercomputer.com

This script uses Robocopy to back up a Windows user's files before a reinstall, migration or hardware replacement.

---

## Features

- Backs up the current Windows user's files
- Includes OneDrive, Dropbox and Google Drive
- Skips temporary files and common cache folders
- Auto-detects a removable USB drive
- Allows the user to choose a different backup drive
- Shows file progress, copied data and ETA using Robocopy
- Can be stopped and run again later
- Creates a backup log

---

## How stopping and restarting works

You can press `CTRL+C` to stop the backup.

You can run the script again later.

Robocopy will only copy new or changed files, so it will not start from scratch.

---

## What it backs up

- Desktop
- Documents
- Downloads
- Pictures
- Videos
- Music
- OneDrive
- Dropbox
- Google Drive
- Work folders
- Project folders
- Other user-created files

---

## What it skips

- Temporary files
- Browser cache
- Windows cache
- Crash dumps
- Thumbnails
- Log files
- Recycle Bin
- Application cache folders

---

## How to use

1. Download `ccc-user-backup.bat`
2. Plug in an external hard drive or USB drive.
3. Right-click the script.
4. Select **Run as administrator**.
5. The script will try to detect the backup drive.
6. Press `ENTER` to use the detected drive, or type another drive letter.
7. Wait for the backup to finish.
8. Open the backup folder.
9. Check your important files.
10. Open several files to make sure they work.
11. Only wipe, reinstall or replace the computer after verifying the backup.

---

## Backup location

Example:

```text
E:\CCC-Backups\COMPUTERNAME\USERNAME
```

---

## Important

A backup is only a backup if you have tested it.

Before wiping or reinstalling a computer:

- Check Documents
- Check Desktop
- Check Downloads
- Check Pictures
- Check Videos
- Check OneDrive, Dropbox or Google Drive if used
- Check any work folders
- Open several files to confirm they are readable

Only proceed once you are happy the backup is complete.

---

## Support

This script is provided free by **Computer Computer Computer**.

For help with:

- IT Support
- Microsoft 365
- Cyber Security
- Cloud Migrations
- Backups
- Business IT

visit:

https://computercomputercomputer.com

If you find this useful, please ⭐ the repository.
