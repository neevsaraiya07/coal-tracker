# Coal Tracker

A local Java web app for managing coal inventory and shipment requests. It uses XAMPP MariaDB/MySQL for storage and includes a small Python inventory CSV validator.

## Features

- Supplier and demander registration with role confirmation and password hashing.
- User ID and password login, plus Google sign-in and account linking.
- Supplier inventory management with searchable mine/yard/depot locations and a 50 tonne supply threshold.
- Demander offer browsing and shipment requests with source, destination, quantity, quality notes, and shipment details.
- Supplier-controlled dispatch and expected delivery dates. Suppliers can set dates when moving a request to **In Transit**, and set a revised expected date when marking it **Delayed**; the app calculates the additional delay in days.
- Supplier shipment status updates. Rejecting a pending request restores its reserved quantity to inventory.
- Responsive dashboards and tabular inventory, offers, and shipment views.

## Requirements

- Windows
- JDK 21
- XAMPP with MariaDB/MySQL
- Python 3 (only for the optional CSV validator)

The app's Java server serves the website directly on port 8080 by default. XAMPP Apache is not required; keep XAMPP **MySQL** running.

## Setup

1. Start **MySQL** in the XAMPP Control Panel.
2. Open `http://localhost/phpmyadmin`, choose **Import**, select `database/schema.sql`, and click **Import**. This creates the database and tables for a new installation.
3. Run `build.bat` from the project folder. The first build downloads MySQL Connector/J 9.5.0 into the ignored `target` folder, so an internet connection is needed once.
4. Run `run.bat`. Open `http://localhost:8080`.
5. Create a Supplier account and a Demander account to explore both workspaces.

If port 8080 is already occupied, set a free port in the same PowerShell window before starting the app, for example:

```powershell
$env:PORT = "8081"
.\run.bat
```

## Existing database upgrades

For an existing `coal_tracker` database created before these features, import each of these SQL files once in phpMyAdmin (select `coal_tracker` → **Import**):

- `database/migrations/20261201_google_signin.sql` adds the Google account identifier and `Rejected` status.
- `database/migrations/20261201_supplier_scheduled_dates.sql` allows the supplier to schedule dates after a demander submits a request.

New installations already get these columns and statuses from `database/schema.sql` and do not need the migrations.

## Google sign-in

The project is configured with a public Google Web client ID for `http://localhost:8081`. Google sign-in requires an internet connection and an OAuth consent configuration that permits the testing account. Override the client ID in the same PowerShell session if using a different one:

```powershell
$env:GOOGLE_CLIENT_ID = "your-web-client-id.apps.googleusercontent.com"
$env:PORT = "8081"
.\run.bat
```

Google users can create a Supplier or Demander profile, or link Google to an existing account after confirming that account's Coal Tracker User ID and password. This flow uses the public client ID only; never add a Google client secret to the project or GitHub.

## Database configuration

Defaults match a common XAMPP setup: `jdbc:mysql://localhost:3306/coal_tracker`, user `root`, and an empty password. If your settings differ, configure `COAL_DB_URL`, `COAL_DB_USER`, and `COAL_DB_PASSWORD` in the PowerShell session before running `run.bat`.

## Python CSV validator

The optional validator checks a CSV before manual import. It expects the columns `coal_grade,location,quantity` and does not connect to the database.

```powershell
python tools/validate_inventory.py inventory.csv
```

## Location suggestions

Searchable suggestions are based on published Coal India operator areas. They are not a live facility registry; suppliers may enter another location. Sources: [Coal India UTTAM operator-area directory](https://uttam.coalindia.in/contact.html) and [Western Coalfields Limited Annual Report 2023–24](https://docs.westerncoal.in/ANNUAL_REPORT_2023-24-WCL-eng.pdf).

## Notes

- Inventory and shipment operations use MySQL transactions and row locking to avoid accepting a stale or insufficient offer.
- The Windows build script downloads MySQL Connector/J 9.5.0 from Maven Central into the ignored `target` folder. Maven dependency metadata is also in `pom.xml`.
- This is a local development project. Configure a database password and HTTPS/session expiry before exposing it to the public internet.

