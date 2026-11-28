# Excel tools & ID lookup

## Installation

After the first online sign-in, the app installs GCV's Excel add-ins within minutes:

- **GCV Loader**: loads and updates the other add-ins.
- **GCV Logger**
- **GCV Student Lookup**: a student's details by ID number.
- **GCV English Names**

**Close every Excel window and open Excel again** for them to appear. To check them, click the app's icon next to the clock: the **Excel tools** section shows each add-in's version.

## ID lookup

It works offline once the ID lookup data has finished downloading (the [Sync](/en/guide/sync) page). The **Excel tools service** must show **Running** in the App services window; otherwise press **Start**.

| You see | It means |
|---|---|
| The person's details | Found. |
| Not found | A valid number that is not in the registry. |
| Invalid number | Not 9 digits, or the check digit is wrong. |
| Data unavailable | The download has not finished yet, or the offline period has ended. |

## Updates

The app checks the add-ins once a day. An update waits for Excel to restart and shows **waits for Excel to restart** until then.
