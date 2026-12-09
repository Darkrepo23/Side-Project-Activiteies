# 🧾 Personal Information Management System

> A classic **ASP.NET Web Forms** application built with **Visual Studio 2010**, **VB.NET**, and **SQL Server**. It stores, displays, edits, and deletes personal information records through a clean card-based interface.

---

## ✨ At a glance

| | |
|---|---|
| **Type** | ASP.NET **Web Site** (not Web Application) |
| **Language** | Visual Basic .NET |
| **Framework** | .NET Framework 4.0 |
| **IDE** | Visual Studio 2010 |
| **Database** | SQL Server / SQL Server Express (`asp_website`) |
| **Data access** | `SqlConnection`, parameterized inline SQL via `App_Code\Connection.vb` |
| **UI** | Web Forms server controls + plain CSS (no frameworks) |
| **Dev server** | ASP.NET Development Server, port `52632`, path `/WebSite1` |

---

## 🚀 Features

- **14 input controls** covering identity, contact, and emergency-contact details
- **Create** records with the **Save Information** button
- **Read** records in a styled GridView sorted by newest first
- **Update** records by loading them into the form with **Edit → Update Information** (no inline grid editing)
- **Delete** records with a confirmation prompt
- **Validation** for required names, email format, birth date, and 11-digit mobile numbers
- **Clear** button that resets the entire form
- **Responsive layout** with cards, grid, and hover states
- **Animated background** — drifting aurora colours, floating blurred orbs, and twinkling sparkles (anime.js), with a one-time page reveal
- **Reduced-motion support** — the decorative animation is disabled when the OS asks for less motion
- **Edit in the form** — the grid's Edit button loads the record into the form for updating
- **Master-page layout** — the shared header, footer, background and the single `<form runat="server">` live in `Site.master`, so pages can never create the "only one server-side Form tag" error
- **Portable connection** — the SQL Server instance is auto-detected, so the project runs on another laptop without editing code

---

## 🧱 Project structure

```text
Master page\                           ← Solution folder / Git repository
├── WebSite1.sln
├── WebSite1.suo
├── script.sql                         ← Creates asp_website + table (run once per laptop)
├── README.md                          ← this file
│
└── WebSite1\                          ← Website content (inside the project)
    ├── Site.master                    ← Shared layout + the only server-side form
    ├── Site.master.vb                 ← Master page code-behind
    ├── Default.aspx                   ← Content page: form + GridView
    ├── Default.aspx.vb                ← Code-behind: validation & CRUD
    ├── web.config                     ← Compilation settings + optional connection string
    ├── style\
    │   └── StyleSheet.css             ← All styling + background scene
    ├── script\
    │   ├── anime.min.js               ← anime.js 3.2.2 (MIT, vendored locally)
    │   └── background.js              ← Looping orbs, sparkles, page reveal
    └── App_Code\
        └── Connection.vb              ← SQL Server connection helper
```

> 💡 Everything is inside this one folder. `WebSite1.sln` opens `WebSite1\` with a relative path, so you can copy the whole `Master page` folder to another laptop and it still opens. Files in `App_Code` are compiled automatically by a Web Site project.

---

## 🗃️ Database

**Database:** `asp_website`  
**Table:** `dbo.PersonalInformation`

> The schema below matches what the current code expects. If your live table differs, update the columns or the SQL in `Default.aspx.vb`.

### Columns

| # | Column | SQL type | Nullable | Form control |
|---:|---|---|:---:|---|
| 1 | `ID` | `INT IDENTITY(1,1)` | No | *(primary key, hidden)* |
| 2 | `FirstName` | `NVARCHAR(100)` | No | `txtFirstName` |
| 3 | `MiddleName` | `NVARCHAR(100)` | Yes | `txtMiddleName` |
| 4 | `LastName` | `NVARCHAR(100)` | No | `txtLastName` |
| 5 | `DisplayName` | `NVARCHAR(100)` | No | `txtDisplayName` |
| 6 | `BirthDate` | `DATE` | Yes | `txtBirthDate` |
| 7 | `Gender` | `NVARCHAR(10)` | Yes | `rblGender` |
| 8 | `CivilStatus` | `NVARCHAR(20)` | Yes | `ddlCivilStatus` |
| 9 | `Nationality` | `NVARCHAR(100)` | Yes | `txtNationality` |
| 10 | `PlaceOfBirth` | `NVARCHAR(255)` | Yes | `txtPlaceOfBirth` |
| 11 | `Email` | `NVARCHAR(255)` | Yes | `txtEmail` |
| 12 | `Contact` | `NVARCHAR(11)` | Yes | `txtContact` |
| 13 | `Address` | `NVARCHAR(500)` | Yes | `txtAddress` |
| 14 | `EmergencyName` | `NVARCHAR(200)` | Yes | `txtEmergencyName` |
| 15 | `EmergencyContact` | `NVARCHAR(11)` | Yes | `txtEmergencyContact` |
| 16 | `CreatedDate` | `DATETIME2(0)` | No | *(default: `SYSDATETIME()`)* |

### Create-table script

```sql
USE [asp_website];
GO

IF OBJECT_ID(N'dbo.PersonalInformation', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.PersonalInformation
    (
        ID                INT IDENTITY(1,1) NOT NULL
            CONSTRAINT PK_PersonalInformation PRIMARY KEY,

        FirstName         NVARCHAR(100) NOT NULL,
        MiddleName        NVARCHAR(100) NULL,
        LastName          NVARCHAR(100) NOT NULL,
        DisplayName       NVARCHAR(100) NOT NULL,
        BirthDate         DATE          NULL,

        Gender            NVARCHAR(10)  NULL
            CONSTRAINT CK_PI_Gender CHECK (Gender IN (N'Male', N'Female')),

        CivilStatus       NVARCHAR(20)  NULL
            CONSTRAINT CK_PI_CivilStatus
            CHECK (CivilStatus IN (N'', N'Single', N'Married', N'Widowed', N'Divorced')),

        Nationality       NVARCHAR(100) NULL,
        PlaceOfBirth      NVARCHAR(255) NULL,
        Email             NVARCHAR(255) NULL,

        Contact           NVARCHAR(11)  NULL
            CONSTRAINT CK_PI_Contact
            CHECK (Contact IS NULL OR
                   (LEN(Contact) = 11 AND
                    Contact LIKE N'09[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')),

        Address           NVARCHAR(500) NULL,
        EmergencyName     NVARCHAR(200) NULL,

        EmergencyContact  NVARCHAR(11) NULL
            CONSTRAINT CK_PI_EmergencyContact
            CHECK (EmergencyContact IS NULL OR
                   (LEN(EmergencyContact) = 11 AND
                    EmergencyContact LIKE N'09[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')),

        CreatedDate       DATETIME2(0) NOT NULL
            CONSTRAINT DF_PI_CreatedDate DEFAULT (SYSDATETIME())
    );
END
GO
```

### Connection string (portable)

No code change is needed when the project moves to another laptop. `App_Code\Connection.vb` resolves the server automatically:

1. If `web.config` defines `PersonalInfoDb` in `<connectionStrings>`, that value is used.
2. Otherwise the common local instances are tried in order: `<ComputerName>\SQLEXPRESS`, `.\SQLEXPRESS`, `(local)\SQLEXPRESS`, `localhost\SQLEXPRESS`, `(LocalDB)\v11.0`, `(LocalDB)\MSSQLLocalDB`, `.\SQLExpress`, `.`, `(local)`, `localhost`.
3. Finally the SQL Server Browser service is asked for any other named instance, and the first server that answers is used.

Windows Authentication is used, so the app runs under the current user's SQL permissions. The result is cached for the life of the application.

To pin a specific server instead of auto-detecting, add this to `web.config`:

```xml
<connectionStrings>
  <add name="PersonalInfoDb"
       connectionString="Data Source=YOUR-PC\SQLEXPRESS;Initial Catalog=asp_website;Integrated Security=True"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

> 💡 Before running on a new laptop, run `script.sql` once so the `asp_website` database and its table exist. It is safe to run more than once.

---

## 🧠 How the code is organized

### `Site.master`

The shared layout: `<head>`, the animated background, the page header, the footer, and the site's **only** `<form runat="server">`. `Default.aspx` plugs its cards into the `MainContent` placeholder. Because the form lives here, a content page that accidentally adds its own form is the only way to trigger *"A page can have only one server-side Form tag"* — and the fix is always to delete the page-level form.

### `Default.aspx.vb`

| Member | Purpose |
|---|---|
| `btnSubmit_Click` | Calls `Register()` |
| `Register()` | Validates input, builds the parameterized `INSERT`, then refreshes the grid |
| `btnClear_Click` / `ClearForm()` | Resets every input control and dropdown |
| `Page_Load` | Sets the birth-date textbox to HTML `type="date"` with `min`/`max`; loads records on first request |
| `LoadRecords()` | Runs `SELECT * ... ORDER BY ID DESC` and binds the GridView |
| `gvRecords_RowCommand` | Handles the **Edit** and **Delete** action links |
| `LoadRecordForEdit()` | Loads every field of the selected record into the form textboxes/inputs |
| `UpdateRecord()` | Validates the form and saves changes via `UPDATE ... WHERE ID = @ID` |
| `DeleteRecord()` | Deletes a record by ID after the confirmation prompt |
| `ValidateForm()` | Validates and converts every field, returning a typed record or a friendly error |
| `TryParseDateInput()` | Accepts only a real calendar date; rejects future dates and dates before 1900 |
| `SafeText()` / `FormatDateForInput()` | Fall back safely when a stored value is `NULL` or cannot be converted |
| `ToDbValue()` | Converts blank optional values to `DBNull.Value` |
| `ShowAlert()` | Displays safe JavaScript alert messages |
| `Connection.LastError` | Captures database/conversion errors so the page can show a message instead of crashing |

### `App_Code\Connection.vb`

A tiny helper that owns the `SqlConnection`, collects `SqlParameter`s through `AddParam()`, and exposes `Query(sql)` for both reads and writes. Results land in `Data` / `DataCount`.

---

## ✅ Validation rules

- **First Name, Last Name, Display Name** — required on insert and update
- **Email** — optional, but must look like `username@gmail.com`
- **Contact / Emergency Contact** — optional, but must be exactly `09` + 9 digits
- **Birth Date** — optional, parsed with `DateTime.TryParse`
- **Gender / Civil Status** — optional; blank values are stored as `NULL`

Client-side `oninput` filters also strip non-letters from name fields and non-digits from contact fields.

---

## 🎨 Styling notes (`style\StyleSheet.css`)

- `.card`, `.form-grid`, `.form-group` — responsive form layout
- `.btn-primary` / `.btn-secondary` — the page-level buttons
- `.records-table` — GridView table, headers, hover row
- `.records-table a` — shared action-link styling
- `.records-table a.btn-edit` — blue **Edit** link
- `.records-table a.btn-delete` — red **Delete** link
- `.form-mode` — badge that shows which record is being edited

> The action links are `LinkButton`s, whose `href` is a postback script, so their colors are set through the `btn-edit` / `btn-delete` classes instead of href matching.

---

## ▶️ Running locally

1. Copy the whole `Master page` folder to the other laptop — the solution and the website are both inside it.
2. Open `WebSite1.sln` in **Visual Studio 2010**.
3. Run `script.sql` once in SQL Server Management Studio to create `asp_website` and its table.
4. Make sure a SQL Server / SQL Express / LocalDB instance is running — the connection is detected automatically.
5. Press **F5** (or **Ctrl+F5** without debugging).
6. The site opens on the ASP.NET Development Server at `http://localhost:52632/WebSite1/`.

If a CSS change doesn't appear, press **Ctrl+F5** in the browser to bypass the cache.

---

## 🔧 Known limitations

- SQL statements are inline (parameterized, but no stored procedures)
- Auto-detection can add a few seconds to the first request while it probes SQL Server instances
- No paging, search, or sorting on the GridView
- No photo upload or file storage
- Age is not stored — derive it from `BirthDate` when needed
- No automated tests

## 💡 Possible improvements

- Add search/filter and paging to the records table
- Convert the GridView action column to `TemplateField`s for finer control
- Add a photo upload field
- Add unit tests for validation helpers

---

**Personal Information Management System** — a small, practical Web Forms CRUD project.
