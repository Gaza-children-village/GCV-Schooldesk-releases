# Download & install

## What you need

- A computer with **Windows 10 or Windows 11 (64-bit)**.
- Internet for the first sign-in and for downloading the ID lookup data (about 126 MB, once).
- Your username and temporary password from the IT department.

::: info One secretary per laptop
A laptop belongs to the first secretary who signs in online on it. To hand it to someone else, IT reinstalls the app after all recorded attendance has been sent.
:::

## 1. Download the installer

1. Open the [latest release](https://github.com/Gaza-children-village/GCV-Schooldesk-releases/releases/latest).
2. Under **Assets**, download the file ending in `-setup.exe`.

::: tip Best: from the IT department
Windows may warn about a file downloaded in a browser. Copying the installer from a USB stick or a shared folder avoids that warning.
:::

## 2. For the IT department (once per computer)

IT signs the app with Gaza Children Village's certificate. Install the root certificate once, so the publisher shows as **Gaza Children Village** and updates are accepted only from the same publisher. In PowerShell as administrator, with `gcv-root.crt` from IT:

```powershell
(Get-PfxCertificate .\gcv-root.crt).Thumbprint   # must match the thumbprint IT keeps on record
Import-Certificate -FilePath .\gcv-root.crt -CertStoreLocation Cert:\LocalMachine\Root
```

## 3. Install

1. Run the `…-setup.exe` file.
2. If **Windows protected your PC** appears: check that the publisher is **Gaza Children Village**, then choose **More info** and **Run anyway**.
   If it says **Unknown publisher**, stop and contact IT.
3. The installation finishes on its own and puts a **GCV Staff Attendance** shortcut on the desktop.

## 4. First start

1. While online, open the app and sign in with your username and temporary password.
2. Choose a new password (required after a temporary one).
3. The app downloads your academy's staff list, then in the background:
   - downloads the ID lookup data: follow it on the [Sync with central](/en/guide/sync) page;
   - installs the Excel tools within minutes: restart Excel afterwards.

## Updates

The app checks for updates and installs them by itself. You never need to download new versions by hand.
