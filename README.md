# BMI Calculator 🧮

A modern **Body Mass Index (BMI) Calculator** built for **HarmonyOS / OpenHarmony** wearable devices, phones, and tablets using the ArkTS language and the HarmonyOS (Stage) development model.

The app lets users enter their weight and height, calculates their BMI, displays the result on an interactive gauge with a color‑coded category, and stores a history of past calculations locally on the device.

---

## ✨ Features

- 🎚️ **Quick value pickers** – Tap the Weight / Height fields to adjust values via a custom value‑picker dialog (Weight: 30–200 kg, Height: 100–250 cm).
- 🚻 **Gender toggle** – Select Male / Female with haptic feedback.
- 📊 **Visual BMI gauge** – An animated `Gauge` component with a color‑coded scale (blue → green → yellow → orange → red).
- 🏷️ **Category & message** – Shows the BMI category (Underweight, Normal, Overweight, Obese Class I, Obese Class II) plus a motivational message.
- 📜 **Calculation history** – Every result is saved locally and can be reviewed in a dedicated History page.
- 📱 **Responsive** – Supports wearable, phone, and tablet device types.
- 📳 **Haptic feedback** – All taps trigger a short vibration for a polished touch feel.

---

## 🧮 BMI Formula & Categories

```
BMI = weight (kg) / height (m)²
```

| Category        | BMI Range        | Display Color |
|-----------------|------------------|---------------|
| Underweight     | `< 18.5`         | #3CAAFF (Blue)    |
| Normal          | `18.5 – 24.9`    | #44E643 (Green)   |
| Overweight      | `25.0 – 29.9`    | #FDE912 (Yellow)  |
| Obese Class I   | `30.0 – 34.9`    | #FF9416 (Orange)  |
| Obese Class II  | `>= 35.0`        | #F60207 (Red)     |

---

## 📁 Project Structure

```
BMI_Calculator/
├── AppScope/                     # App‑level resources & configuration
│   ├── app.json5                 # bundleName, version, app icon, label
│   └── resources/                # app icon & string resources
├── build-profile.json5           # App build config (products, signing)
├── hvigorfile.ts                 # App-level Hvigor tasks
├── oh-package.json5              # Project-level dependencies
├── local.properties          
├── code-linter.json5             # Code style linter config
└── entry/                        # Main (entry) module
    ├── build-profile.json5
    ├── hvigorfile.ts             # HAP-level Hvigor tasks
    ├── oh-package.json5
    ├── obfuscation-rules.txt
    └── src/main/
        ├── module.json5          # Module & ability declaration
        ├── resources/            # Strings, colors, media, multi-locale
        └── ets/
            ├── entryability/
            │   └── EntryAbility.ets     # Ability lifecycle + DB init
            ├── entrybackupability/
            │   └── EntryBackupAbility.ets
            ├── components/
            │   ├── CheckBox.ets              # Gender toggle component
            │   ├── CustomValuePickerDialog.ets # Value picker dialog
            │   └── Header.ets               # App header
            ├── pages/
            │   ├── Index.ets                # Home / input page
            │   ├── TabPage.ets              # BMI result gauge page
            │   └── HistoryPage.ets          # Saved records list
            └── utils/
                └── DBManager.ets            # RdbStore singleton (CRUD)
```

### Key modules

| File | Purpose |
|------|---------|
| **`EntryAbility.ets`** | UIAbility lifecycle; initializes the database (`DBManager`) on creation. |
| **`Index.ets`** | `@Entry` home page — gender, weight & height pickers, Calculate & History buttons, plus `Navigation` stack. |
| **`TabPage.ets`** | Shows the calculated BMI value on an `Gauge` with category, color, and message. |
| **`HistoryPage.ets`** | Lists all previously saved records from the database in reverse date order. |
| **`DBManager.ets`** | Singleton wrapper around Relational Store (`bmi_records` table) — `init`, `insertRecord`, `queryAll`. |
| **`CustomValuePickerDialog.ets`** | Reusable picker dialog used for both weight and height. |
| **`CheckBox.ets` / `Header.ets`** | Reusable UI components for gender selection and the app title bar. |

---

## 🛠️ Tech Stack

- **Language:** ArkTS (TypeScript on the ArkUI runtime)
- **UI Framework:** ArkUI declarative programming (state‑managed `@Component` / `@Entry` pages)
- **Development Model:** Stage (API Type)
- **Architecture:** Single `@Entry` `Index` page + `Navigation` stack with `NavDestination` pages
- **Local storage:** Relational Store (`@kit.ArkData`) — SQLite‑based `bmi.db` database
- **System kits:** `@kit.AbilityKit`, `@kit.ArkUI`, `@kit.ArkData`, `@kit.SensorServiceKit` (vibration), `@kit.PerformanceAnalysisKit` (logging)
- **Build tooling:** Hvigor (`@ohos/hvigor-ohos-plugin`)
- **SDK / compatible version:** `5.0.2(14)`, runtime `HarmonyOS`

---

## 🔧 Requirements

- **DevEco Studio** (latest stable release)
- **HarmonyOS SDK** version **5.0.2 (API 14)** or compatible
- An IDE preview / emulator, or a physical device for running the app

---

## 🚀 Getting Started

1. **Clone / open** the project folder in **DevEco Studio**.
   > Make sure the `Signing Config` for your product is enabled under `File → Project Structure → Signing Configs`, or the app may not build/install on a real device.

2. **Sync dependencies** – DevEco Studio will download and install the project dependencies from `oh-package.json5` automatically.

3. **Run** – Connect a device or start the Previewer / emulator, select the `default` product (or `debug` build mode), and click **Run ▶**.

---

## 🖱️ How to Use

1. Choose your **gender** (Male / Female).
2. Tap **Weight** and **Height** to adjust the values with the picker dialogs.
3. Press **Calculate** — the result is saved and the gauge page opens showing your BMI, category, and a message.
4. Press **History** at any time to review past calculations.

---

## 🗄️ Database Schema

Table: `bmi_records` (`entry/src/main/ets/utils/DBManager.ets`)

| Column  | Type      | Description          |
|---------|-----------|----------------------|
| `id`    | INTEGER   | Primary key, auto‑increment |
| `weight`| REAL      | Weight in kg         |
| `height`| REAL      | Height in cm         |
| `bmi`   | REAL      | Calculated BMI value |
| `date`  | INTEGER   | Timestamp (ms since epoch) |

Records are queried in **descending** date order (most recent first).

---

## 📦 Permissions

- `ohos.permission.VIBRATE` — used to provide haptic feedback on button taps.

---

## 🧪 Testing

The project includes the required test scaffolding for HarmonyOS projects:

- **`@ohos/hypium`** (1.0.21) — unit/framework testing
- **`@ohos/hamock`** (1.0.0) — mock support

Tests run through DevEco Studio (`ohosTest` target). Add your own test suites under a test directory per HarmonyOS conventions.

---

## 🗂️ Build & Analysis Commands (Hvigor)

Run inside the project root via DevEco Studio's built‑in terminal or the hvigor CLI:

```bash
# Sync dependencies
hvigorw sync

# Assemble the default product (debug)
hvigorw assembleHap --mode module -p product=default

# Assemble release build
hvigorw assembleHap --mode module -p product=default -p buildMode=release
```

*Exact task names may vary by Hvigor/DevEco Studio version — check with `hvigorw --help`.*

---

## 📄 License

No license has been specified for this project. The app bundle identifiers and vendor are placeholders (`com.example.bmi_calculator`, `example`); update `AppScope/app.json5` before distribution.