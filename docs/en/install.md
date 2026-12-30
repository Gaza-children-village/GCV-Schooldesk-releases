# Download & install

## What you need

- A computer with **Windows 10 or Windows 11 (64-bit)**.
- Internet for the first sign-in and for downloading the ID lookup data (about 126 MB, once).
- The username and temporary password you were given.

::: info One secretary per laptop
A laptop belongs to the first secretary who signs in online on it. To hand it to someone else, the app is reinstalled after all recorded attendance has been sent.
:::

## 1. Download the installer

1. Open the [latest release](https://github.com/Gaza-children-village/GCV-Schooldesk-releases/releases/latest).
2. Under **Assets**, download the file ending in `-setup.exe`.

::: tip Best: from a USB stick
Windows may warn about a file downloaded in a browser. Copying the installer from a USB stick or a shared folder avoids that warning.
:::

## 2. Prepare the computer (once per computer)

The app is signed with Gaza Children Village's certificate. Install the root certificate once, so the publisher shows as **Gaza Children Village**.

::: warning Required for updates
Without this certificate the app installs with an "Unknown publisher" warning, but **every later update is refused**. Do not skip this step.
:::

1. Download [setup-gcv-root.ps1](https://gaza-children-village.github.io/GCV-Schooldesk-releases/it/setup-gcv-root.ps1){download="setup-gcv-root.ps1"} (and [gcv-root.crt](https://gaza-children-village.github.io/GCV-Schooldesk-releases/it/gcv-root.crt){download="gcv-root.crt"} into the same folder, for computers without internet).
2. Open **PowerShell as administrator** in that folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup-gcv-root.ps1
```

3. The script checks that the certificate is exactly Gaza Children Village's, installs it and prints **Done** in green. If it prints **FAILED**, nothing changed on the computer: contact the administration.

::: details The certificate's fingerprints (to check by hand)
- **SHA-1:** `73A58EA9159E400E9782F89A8939C076F1E941DD`
- **SHA-256:** `AE7F0836101F1D0B4432CAB1A548558BCCB8D18788A7D2860BD93E75BF4A5C44`
- **Subject:** Gaza Children Village Code Signing Root, valid 2026-11-26 to 2036-11-23
:::

## 3. Install

1. Run the `…-setup.exe` file.
2. If **Windows protected your PC** appears: check that the publisher is **Gaza Children Village**, then choose **More info** and **Run anyway**.
   If it says **Unknown publisher**, stop and contact the administration.
3. The installation finishes on its own and puts a **GCV Staff Attendance** shortcut on the desktop.

## 4. First start

1. While online, open the app and sign in with your username and temporary password.
2. Choose a new password (required after a temporary one).
3. The app downloads your academy's staff list, then in the background:
   - downloads the ID lookup data: follow it on the [Sync with central](/en/guide/sync) page;
   - installs the Excel tools within minutes: restart Excel afterwards.

## Updates

The app checks for updates and installs them by itself. You never need to download new versions by hand.
