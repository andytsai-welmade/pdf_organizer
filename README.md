# PDF Organizer — Modular Python Desktop Application

[![PyPI Python Version](https://img.shields.io/pypi/pyversions/3.14.10)](https://www.python.org/downloads/)
[![User Guide](https://img.shields.io/badge/User_Guide-PDF-FF5555?style=flat&logo=adobe-acrobat-reader&logoColor=white)](./media/PDF_Organizer_User_Guide.pdf)


One scanned PDF page becomes one output PDF, named from an Excel product database. For step-by-step instructions on using PDF Organizer,please refer to the [User Guide](./media/PDF_Organizer_User_Guide.pdf).



## Download & Installation

Download the latest Windows release from the
[GitHub Releases](https://github.com/andytsai-welmade/pdf_organizer/releases/latest) page.

1. Download the Windows ZIP package from the Assets section.
2. Extract all files.
3. Open the extracted PDF_Organizer folder.
4. Run `PDF_Organizer.exe`.

No Python installation is required.

Do not delete or rename the accompanying dependency folder.
Refer to the User Guide for detailed instructions.



## Project layout

```text
PDF_Organizer/
├── main.py                    # Application entry point
│
├── modules/
│   ├── excel_handler.py       # Read Excel product database
│   ├── pdf_handler.py         # Open, preview, export PDF pages
│   ├── filename_generator.py  # Filename rules and date formatting
│   ├── validators.py          # Filename-safe product codes
│   └── page_state.py          # Per-page selections and saved path
│
├── ui/
│   └── main_window.py         # PySide6 widgets and interactions
│
├── tests/
│   ├── test_core.py           # Filename tests
│   └── test_excel_handler.py  # Excel handler tests
│
├── data/                      # Put your Excel file here (optional)
├── output/                    # Optional export folder
├── requirements.txt
└── build_windows.bat          # Build a Windows executable
```


### Build on an approved Windows computer

<!-- > TODO: Create an .exe file to execute this project -->
Add the package into `:nas\Engineer\AMC maintenace`

## Run source code (on a computer with Python)

- Run with Python:
```powershell
python -m pip install -r requirements.txt
python main.py
```

- Run from virtual env:
```powershell
.venv\Scripts\python.exe .\main.py
```


### Run tests
- Run with python:

```powershell
python -m unittest discover -s tests -v
```

### Export project to .exe file
```powershell
python -m PyInstaller --noconfirm --clean --onedir --windowed --name PDF_Organizer main.py
```
The exported file can be find in `.\dist\PDF_Orginizer\PDF_Orginizer.exe`

## Build Windows Executable

This project uses PyInstaller to package the Python application into a standalone Windows desktop application.

### Prerequisites

- Windows 10/11
- Python installed (for building only)
- Internet access for the initial dependency installation

### Build the application

Open PowerShell in the project root directory and run:

```powershell
.\build_windows.bat
```

The script automatically:

1. Creates a `.venv` virtual environment if necessary.
2. Installs the dependencies listed in `requirements.txt` and PyInstaller.
3. Builds the application using PyInstaller in `--onedir` mode.

Create the release `.zip` file
```powershell
tar.exe -a -cf PDF_Organizer_vx.x.x_Windows.zip -C dist PDF_Organizer
```

### Output location

After a successful build:

```text
dist/
└── PDF_Organizer/
    ├── PDF_Organizer.exe
    └── _internal/
```

Launch the application using:

```powershell
.\dist\PDF_Organizer\PDF_Organizer.exe
```

### Notes

- Build the executable on Windows.
- Rebuild after making changes to the source code.
- The generated `build/` and `dist/` directories are excluded from Git.
- Test the executable on another Windows computer before distributing it.
- Follow company IT policies when installing or distributing internal applications.

<!-- ## Excel format

Use the first worksheet with **column A = Product Code** and **column B = Product Name**. A header is optional. Set column A's format to **Text** before entering codes such as `1.10`.

| Product Code | Product Name |
|---|---|
| 1.11 | Product 11 |
| 2.3 | Product 23 |

## Usage

1. Open the scanned PDF.
2. Load the Excel product database.
3. Choose an output folder.
4. Configure items' numbers and names (using the excel form)
4. For each page, search for products, enter quantities, set month/year, then select **Save & Continue**.
5. The resulting filename looks like `1.11x1, 2.3x2, Oct 2026.pdf`.

Existing output files are not silently overwritten. If you rename a previously exported page, the old export is retained and you are notified. The original scanned PDF is never modified. -->


## Upgrade Priority

> TODO: Update when more functions needed.

| Versions | Feature | Files to modify | Status |
|---|---|---|---|
| V1.0.0 | Create User_guide.pdf |  | <b>Done</b> |
| v1.0.0 | Remember previous selected date | `main_window.py`: `save_and_continue()` | <b>Done</b> |
| v1.0.0 | Modify filename in UI |  | <b>Done</b> |
| v1.0.1 | Manage accident closes (close/open another file) after some saves | | <b>Not Started</b> |
| v1.0.1 | Error fix: shut down when too many page back. <br> Possible solution: Use page index mapping instead of memory, could be memory limit?? |  | <b>Not Started</b> |
| v1.0.1 | Select starting/ending page for the PDF |  | <b>Not Started</b> |
| v1.0.1 | Pop out close window warning once finished | | <b>Not Started</b> |
| v1.1.0 | Import expected item quantity | `excel_handler.py`, `excel_config_dialog.py` | <b>Not started</b> |
| v1.1.1 | Show quatity warning to user | 	New `quantity_validator.py`, `main_window.py`, tests\ | <b>Not started</b> |
| v1.2.0 | Delete wrong files (add review mode, overwrite filenames saved) |  | <b>Not started</b> |
| v1.2.1 | (Auto numbering if without item number) |  | <b>Not started</b> |


<!-- ## Excel  comfiguration mapping

Click **Configure product Excel** and choose an `.xlsx` workbook. In the configuration dialog:

1. Select the worksheet from the dropdown.
2. Enter ranges (e.g. `A7:A46` and `B7:B46`) **or** select contiguous vertical cells in the worksheet grid and click the corresponding **Use selected cells** button.
3. Click **Validate ranges and preview mapping**. Check item codes and descriptions.
4. Click **Use this mapping** to return to the PDF organizer. -->

<!-- Ranges can start on different rows but must have the same number of cells; entries are paired by position. Blank WBS/description pairs are skipped. Missing descriptions and duplicate codes are rejected. The visual worksheet preview is limited to the first 250 rows and 24 columns for performance; you can type any valid range manually.

**Item codes:** Store them as text in Excel for maximum reliability. Numeric cells formatted `0.00` are interpreted using that formatting (e.g. `4.10`). If Excel already lost a trailing zero and no number format retains it, the original code cannot be recovered automatically.

**Testing:** From the project folder, run `python -m unittest discover -s tests -v` (using your virtual environment's Python). The visual dialog must also be tested on Windows. -->
