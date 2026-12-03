# Student Management System (Java Swing)

A desktop Student Management System built with **Java Swing** and standard JDK libraries (no external dependencies).

## Features
- **KPI Dashboard**: Live totals for enrolled students, active students, average GPA, and departments.
- **Full CRUD**: Add, edit, inspect, and delete student records via a modal form with input validation.
- **Live Search & Filters**: Filter in real time by student ID, name, email, phone, department, and status (`Active`, `On Leave`, `Graduated`, `Suspended`).
- **Sortable Table & Profile Inspector**: Click column headers to sort numerically/alphabetically; select any row to inspect full profile details on the right panel.
- **CSV Persistence & Import/Export**: Automatically saves records to `data/students.csv` (seeded with sample data on first launch) and supports CSV import (merge or replace) and export.

## Project Structure
- `src/com/studentmgmt/Main.java` — Application entry point
- `src/com/studentmgmt/model/Student.java` — `Student` entity, `Gender` and `Status` enums
- `src/com/studentmgmt/storage/StudentRepository.java` — Repository interface
- `src/com/studentmgmt/storage/CsvStudentRepository.java` — UTF-8 CSV persistence & escaping
- `src/com/studentmgmt/service/StudentService.java` — Validation, search, stats, and CRUD logic
- `src/com/studentmgmt/ui/MainFrame.java` — Main Swing dashboard window
- `src/com/studentmgmt/ui/StudentFormDialog.java` — Add/Edit modal dialog
- `src/com/studentmgmt/ui/StudentDetailsPanel.java` — Selected student profile inspector
- `src/com/studentmgmt/ui/StudentTableModel.java` — Typed table model
- `src/com/studentmgmt/ui/StudentTableRenderer.java` — Custom cell & status badge renderers
- `src/com/studentmgmt/ui/Theme.java` — Colors, typography, and styled components
- `test/com/studentmgmt/StudentServiceTest.java` — Unit and persistence tests

## Build, Test & Run
```powershell
# Compile and run tests
.\build.ps1

# Launch the Swing GUI application
.\run.ps1
```
