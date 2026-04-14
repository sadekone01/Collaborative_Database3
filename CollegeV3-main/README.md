# 📘 College Enrollment Management Database – Version 3.0

---

## 🧭 Table of Contents
- [📘 Overview](#-overview)
- [🗂️ Key Features (v30)](#️-key-features-v30)
- [🧱 Entities & Relationships](#-entities--relationships)
- [⚙️ Stored Procedures](#-stored-procedures)
- [🧮 Functions](#-functions)
- [📁 Files Included](#-files-included)
- [🚀 Getting Started](#-getting-started)
- [👨‍💻 Contributors](#-contributors)
- [🏁 License](#-license)

---

## 📘 Overview

Version 3.0 expands the enrollment system by adding transaction-safe stored procedures and business-logic functions to support real-world college operations.

This version introduces:

- ✔️ Transaction-locking for safe updates & deletes  
- ✔️ Error-handling for invalid enrollments  
- ✔️ Functions that validate business rules (course status + student holds)  
- ✔️ A function to calculate course fill percentage based on room capacity  
- ✔️ Clean stored procedures for adding, deleting, and updating enrollment records  
- ✔️ Transaction-safe grade assignment and course creation procedures
- ✔️ Student validation functions

The database follows a relational academic structure including students, courses, rooms, semesters, and enrollments, and is fully compatible with MySQL Workbench.

---

## 🗂️ Key Features (v3.0)

| Feature | Description |
|---------|-------------|
| 🔐 Transaction-safe stored procedures | Add, update, and delete enrollment with row-level locking |
| 🧮 Smart validation functions | Checks for student holds, course status, and room fill percentage |
| 🎓 Academic structure | Students, courses, rooms, semesters, and enrollment records |
| 🛡 Error handling | Custom messages for invalid requests |
| 🏗 Workbench compatible | `.mwb` file supported for visual schema editing |
| 🔐 Grade management | Transaction-safe grade assignment with locking |
| 🏫 Course creation | Comprehensive course validation with foreign key checks |
| ✅ Student validation | Quick student existence verification |

---

## 🧱 Entities & Relationships

### 📌 Core Tables Used

| Table | Description |
|-------|-------------|
| **student** | Student information and hold status |
| **course** | Course details + open/closed status |
| **room** | Rooms + max capacity |
| **semester** | Academic terms |
| **enrollment** | Tracks which student is enrolled in which course |
| **grade** | Student grades for enrolled courses |
| **user** | User information with role-based access |
| **department** | Academic departments |

---

## ⚙️ Stored Procedures

### 1️⃣ sp_add_enrollment
**Purpose:** Safely inserts a new enrollment while enforcing business rules.

- ✔ Uses transaction locking  
- ✔ Checks if the student is already enrolled  
- ✔ Prevents enrollment if course is closed or if student has a hold  
- ✔ Uses function: `fn_can_enroll`

### 2️⃣ sp_delete_enrollment
**Purpose:** Safely removes a student from a course.

- ✔ Locks the specific enrollment row using `FOR UPDATE`  
- ✔ Checks whether the enrollment exists  
- ✔ Throws a custom SQL error if attempting to delete a non-existent enrollment  
- ✔ Uses `START TRANSACTION` + `COMMIT` for integrity

### 3️⃣ sp_update_student_enrollment
**Purpose:** Updates enrollment information for a student.

- ✔ Locks the student row before updates  
- ✔ Ensures student exists  
- ✔ Updates course, semester, room, or related fields  
- ✔ Rolls back on any error

### 4️⃣ AssignGrade
**Purpose:** Safely assigns or updates student grades with transaction protection.

- ✔ Uses transaction locking with `FOR UPDATE`  
- ✔ Validates enrollment existence before grade assignment  
- ✔ Updates existing grades or inserts new ones  
- ✔ Comprehensive error handling with rollback on failures  
- ✔ Prevents concurrent grade modifications

### 5️⃣ AddNewCourse
**Purpose:** Creates new course offerings with comprehensive validation and transaction safety.

- ✔ Validates all foreign key relationships (room, semester, department, instructor)  
- ✔ Checks for duplicate course names in the same semester  
- ✔ Verifies room capacity availability  
- ✔ Ensures assigned user has instructor privileges  
- ✔ Uses extensive locking to prevent race conditions

---

## 🧮 Functions

### 1️⃣ fn_can_enroll(student_id, course_id)
**What it does:**  

- Returns `TRUE` if the student is allowed to enroll  
- Returns `FALSE` if:  
  - The course is closed  
  - OR the student has a hold  
- Used by `sp_add_enrollment`  

**Business rules enforced:**  
✔ Student account must be clear (no holds)  
✔ Course must be open  
✔ Clean deterministic return value

### 2️⃣ f_course_fill_pct(course_schedule_id)
**What it does:**  

- Calculates how full a course is, using:  
  `(number of students enrolled ÷ room max capacity) × 100`  
- Pulls enrolled students from `student_schedule`  
- Gets room capacity from `room_schedule` + `room`  
- Returns a percentage, rounded to 2 decimals  
- Returns `NULL` if capacity is missing

### 3️⃣ IsValidStudent(student_id)
**What it does:**  

- Returns `TRUE` if the student ID exists in the system  
- Returns `FALSE` if the student record doesn't exist  
- Simple boolean validation for data integrity  
- Fast validation for enrollment and reporting operations

---

## 📁 Files Included

| File Name | Purpose |
|-----------|---------|
| `schema.sql` | Full database structure |
| `sample_data.sql` | Insert statements for demo data |
| `stored_procedures.sql` | All 5 procedures (add, delete, update enrollment, grade assignment, course creation) |
| `functions.sql` | Contains all 3 functions |
| `college_enrollment_v3.mwb` | MySQL Workbench diagram |
| `README.md` | This documentation |


## 🚀 Getting Started

1. Open MySQL Workbench

Launch MySQL Workbench on your local machine.

2. Create the database

```sql
CREATE DATABASE af25willa1_college_db;
USE af25willa1_college_db;
```

3. Run the scripts in order:  
   - `schema.sql` – Defines tables and relationships  
   - `sample_data_query.sql` – Adds sample data  
   - `stored_procedure.sql` – Creates the necessary stored procedures
   - `user_defined_function.sql` – Creates the necessary user defined functions

---
<a name="contributors"></a>
## 👨‍💻 Contributors

<a href="https://github.com/onmosa01">
  <img src="https://github.com/onmosa01.png" width="100px" style="border-radius:50%;" alt="Onalenna Mosadi"/><br/>
  <sub><b>Onalenna Mosadi</b></sub>
</a>

<br>

<a href="https://github.com/sadekone01">
  <img src="https://github.com/sadekone01.png" width="100px" style="border-radius:50%;" alt="Sara Kone"/><br/>
  <sub><b>Sara Kone</b></sub>
</a>

---

