# RouterOS Notes for Sprint 1

## Sources Checked

- MikroTik RouterOS Scripting manual.
- MikroTik RouterOS Scripting examples.
- MikroTik RouterOS IP Scan documentation.
- MikroTik RouterOS Files documentation.

## Implementation Notes

- `/tool ip-scan` supports scanning by `address-range` and returns fields such as address, mac-address, DNS, SNMP and NET-BIOS.
- RouterOS scripts can store reusable code in `/system script` and run scripts from WinBox or CLI.
- RouterOS supports arrays/dictionaries and JSON serialization with `:serialize`.
- `:timestamp` is not used for baseline filenames because RouterOS returns time since epoch in a weeks/days format; Sprint 1 uses `/system clock get date` and `/system clock get time` instead.
- File creation is handled with the documented `/file print file=<name>` workaround, followed by setting file contents.
- File content editing in RouterOS UI has practical size limits, so Sprint 1 keeps TXT readable and JSON focused on baseline data.
- Runtime errors are caught with `:onerror` where partial failure should not stop the whole baseline run.

## Current MVP Constraints

- Default site name: `test-object`.
- Default diagnostic interface: `ether2`.
- Default temporary address: `172.22.1.250/16`.
- Default scan range: `172.22.1.1` - `172.22.14.254`, executed as fourteen `/24` address ranges.
- The router stores baseline files only temporarily until the engineer downloads them to the laptop.
