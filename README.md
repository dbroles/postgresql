# User Manager for PostgreSQL
![Main Screen](assets/main_screen.png)

## Three steps to get started:
1. **Connect** to a PostgreSQL server
2. **Select** a user
3. **Grant** privileges (or **revoke**)

## TLDR;
If you are a DBA or software developer this app is for you.  
What do you do with this app? You give it to the helpdesk or security engineer.

![alt text](assets/dbroles.png)

Your job, among many other things, is granting privileges to groups.  
The helpdesk or security engineer is responsible for putting users in these groups.

Employees are hired and fired all the time.  
They are promoted and demoted all the time.  
They change departments all the time.

When you work for a middle to large size organization this can take up a lot of your time quickly.  
You don't care if Karen is hired to work in Human Resources.  
That is something that the Helpdesk person can handle by using this app.


## Requirements

- **PostgreSQL**: Version 16 or newer (tested on PostgreSQL 16, 17, 18 and 19).
- **Permissions**: A PostgreSQL role with `CREATEROLE` (**not** `SUPERUSER`) privileges to manage roles and grant memberships.

## Supported Platforms

- **macOS** (Apple Silicon & Intel) — available on the Mac App Store & [GitHub Releases](https://github.com/dbroles/postgresql/releases)
- **Linux** (Debian, Ubuntu, Fedora, Arch) — available via [GitHub Releases](https://github.com/dbroles/postgresql/releases)
- **Windows** (Windows 10/11) — available on the [Microsoft Store](https://apps.microsoft.com/detail/9n5qqm3lg9fv) & [GitHub Releases](https://github.com/dbroles/postgresql/releases)
- **iOS & iPadOS**
- **Android**

## Security & Credential Storage

- **OS-Level Keyring / Keychain**: Database passwords are never stored in plain text. They are secured using `flutter_secure_storage` backed by Apple Keychain, Windows Credential Manager, Linux Secret Service / Keyring, or Android KeyStore.
- **SSL / TLS**: Supports mandatory SSL/TLS encryption (`sslMode = require`) with live connection security status indicators.

## Code Signing Policy

Free code signing on Windows provided by [SignPath.io](https://signpath.io/), certificate by [SignPath Foundation](https://signpath.org/).

- **Committers & Reviewers:** [dbroles team](https://github.com/dbroles)
- **Approvers:** [dbroles](https://github.com/dbroles)
- **Privacy Policy:** This program will not transfer any information to other networked systems unless specifically requested by the user (connecting to the user-configured PostgreSQL database). See [PRIVACY.md](PRIVACY.md) for full details.
- **Terms of Service:** See [TERMS.md](TERMS.md) for the Terms of Service governing the use of this application.

## Running from Source

1. Install the [Flutter SDK](https://flutter.dev/docs/get-started/install) (stable channel).
2. Clone the repository:
   ```bash
   git clone git@github.com:dbroles/postgresql.git
   cd postgresql
   ```
3. Fetch dependencies and run tests:
   ```bash
   flutter pub get
   flutter test
   ```
4. Launch the application:
   ```bash
   # Desktop targets
   flutter run -d macos
   flutter run -d linux
   flutter run -d windows
   ```

## License

This project is licensed under the PostgreSQL / BSD-style License. See [LICENSE](LICENSE) for details.

## Acknowledgements
- [postgres](https://pub.dev/packages/postgres) – Maintained by István Soós ([@isoos](https://github.com/isoos)) and community contributors.
