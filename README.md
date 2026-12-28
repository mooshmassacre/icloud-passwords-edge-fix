# iCloud Passwords not working in Microsoft Edge on Windows

A small, reversible fix for one specific case: Passwords is **already on** in iCloud for Windows, but the Edge extension keeps showing this message and never asks for the 6-digit code:

> Enable Passwords in iCloud for Windows to use iCloud Passwords with Edge.

The blue **Open iCloud for Windows** button only opens iCloud, and AutoFill does not work.

This is an unofficial workaround. It is not made or endorsed by Apple or Microsoft.

## Try this first

1. Open **iCloud for Windows** and check that **Passwords** is on.
2. Open the **iCloud Passwords** app and check that your passwords are there.
3. In Edge, open `edge://extensions`, turn **iCloud Passwords** off and on again, and click its icon.

If the extension now asks for a 6-digit code, type it. You do not need this fix.

## Check that you have the same problem

1. Click the iCloud Passwords icon in Edge, so that the message appears.
2. Open **Task Manager** and go to **Details**.
3. Right-click a column heading, choose **Select columns** and turn on **Package name**.
4. Find **iCloudPasswordsExtensionHelper.exe**.

If its **Package name** is empty, this fix is for you. If it starts with `AppleInc.iCloud`, you have a different problem and this fix will not help.

## Apply the fix

1. Download [**apply_fix.bat**](https://github.com/mooshmassacre/icloud-passwords-edge-fix/releases/latest/download/apply_fix.bat) and double-click it. Windows may show a security warning because the file came from the internet.
2. In Edge, open `edge://extensions`, turn **iCloud Passwords** off, wait 5 seconds and turn it on again.
3. Open a website and click the iCloud Passwords icon.
4. Type the 6-digit code from the Windows notification. If you do not see it, press **Windows + N**.

It does not need administrator rights, and you do not need to sign out of iCloud or reinstall it.

**To undo it**, download and double-click [**undo_fix.bat**](https://github.com/mooshmassacre/icloud-passwords-edge-fix/releases/latest/download/undo_fix.bat), then restart Edge.

## Connected, but no passwords are suggested?

If the extension says **Your passwords are synced with iCloud Keychain**, it is connected. It shows that message on any page without a sign-in form, such as a YouTube video.

1. Open the website's sign-in page. If it was already open, press **F5** to reload it.
2. Click the user name or email field, or click the iCloud Passwords icon. Your saved accounts for that website should appear.
3. If they do not, right-click the extension icon, open its options and check that **In-Page AutoFill** is on.

## What goes wrong

The extension gets your passwords through a small Apple program, `iCloudPasswordsExtensionHelper.exe`. iCloud for Windows is a Microsoft Store app, so it keeps its settings in a private area that only programs running *inside* its package can see.

On the affected computer, Edge started the helper by its full path in `C:\Program Files\WindowsApps`. Started that way, it ran *outside* the package:

| How the helper was started | Package identity |
|---|---|
| Full path, as Edge does | None |
| Apple's own shortcut (app execution alias) | `AppleInc.iCloud_...` |

The likely explanation is that, from outside the package, the helper cannot see that Passwords is on, so it tells Edge that it is off. After switching to the shortcut, the extension asked for the 6-digit code again, and AutoFill worked on websites.

It is not known why Windows starts the helper without its package identity on some computers.

## What the fix changes

It adds two things for the current Windows user, and nothing else:

- The file `%LOCALAPPDATA%\iCloudPasswordsEdge\com.apple.passwordmanager.json`, which points to Apple's shortcut `%LOCALAPPDATA%\Microsoft\WindowsApps\iCloudPasswordsExtensionHelper.exe`.
- The registry key `HKEY_CURRENT_USER\Software\Microsoft\Edge\NativeMessagingHosts\com.apple.passwordmanager`, which tells Edge to use that file.

Edge still runs Apple's own program, and the file allows only Apple's official Edge extension to use it. The fix does not read, store or send any password. Both `.bat` files are plain text, so you can open them in Notepad and read them first.

## Tested on

One computer, in December 2026:

- iCloud for Windows 15.11.50 (Microsoft Store)
- iCloud Passwords extension 3.4.1
- Microsoft Edge 159
- Windows 11 Pro, build 26300

Other versions may behave differently. Chrome and other browsers were not tested, and this fix does not change them.

If you try it, [open an issue](https://github.com/mooshmassacre/icloud-passwords-edge-fix/issues) with your versions and the result. Never post your passwords, the 6-digit code or screenshots that show accounts.

## License

[MIT](LICENSE). iCloud is a trademark of Apple Inc. Microsoft Edge and Windows are trademarks of Microsoft.
