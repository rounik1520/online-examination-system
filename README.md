# 🎓 Online Examination System

A comprehensive, role-based web application for conducting and managing online examinations. This system provides a seamless platform for administrators, teachers, and students to interact in a digital learning environment.

---

## 🌟 Key Features

### 👨‍💼 Administrator
- **Department & Subject Management**: Create and manage academic departments and subjects.
- **User Verification**: Review and approve registrations for both teachers and students.
- **System Analytics**: Visual dashboard (charts) to monitor system-wide performance and user statistics.
- **Full Control**: Manage the overall integrity of the examination platform.

### 👩‍🏫 Teacher
- **Exam Creation**: Design detailed exams with customizable titles, durations, and marking schemes.
- **Question Bank**: Add and manage multiple-choice questions (MCQs) for each exam.
- **Exam Assignment**: Assign specific exams to individual students or groups.
- **Result Analysis**: View student performance through detailed lists and analytical charts.
- **Exam Status Control**: Toggle exam availability (Active/Inactive).

### 🎓 Student
- **Self-Registration**: Easy registration with department and year selection.
- **Interactive Exam Interface**: Take assigned exams in a timed, user-friendly environment.
- **Instant Feedback**: Receive immediate results and performance summaries after submission.
- **Academic History**: Access a history of previous exams, scores, and detailed answer keys.
- **Profile Management**: Update personal information and track academic progress.

---

## 🛠️ Technology Stack

- **Frontend**: JSP (JavaServer Pages), HTML5, CSS3, JavaScript, Bootstrap.
- **Backend**: Java Servlets, JDBC.
- **Database**: MySQL.
- **Server**: Apache Tomcat 9.0.
- **Build Tool**: Apache Ant.
- **Data Visualization**: Chart.js / Google Charts (via JSP).

---

## ⚙️ Internal System Workings

The Online Examination System follows the **Model-View-Controller (MVC)** design pattern to ensure clear separation of concerns.

### 🔄 1. Request Flow Architecture
This diagram illustrates how a user request (like submitting an exam) is processed through the system layers.

```mermaid
graph TD
    User((User/Student)) -->|"HTTP Request"| WebInterface[JSP/HTML Interface]
    WebInterface -->|"Action/Form Submit"| Servlet[Java Servlet Controller]
    Servlet -->|"Validation & Logic"| Logic{Business Logic}
    Logic -->|"CRUD Operations"| JDBC["JDBC / DBConnection"]
    JDBC -->|"SQL Query"| MySQL[(MySQL Database)]
    MySQL -->|"ResultSet"| JDBC
    JDBC -->|"Data Objects"| Servlet
    Servlet -->|"Forward/Redirect"| WebInterface
    WebInterface -->|"Rendered View"| User
```

### 📝 2. Exam Lifecycle Workflow
The following sequence shows the end-to-end process from exam creation to result generation.

```mermaid
sequenceDiagram
    participant T as Teacher
    participant A as Admin
    participant S as Student
    participant DB as Database

    T->>DB: Create Exam & Add Questions
    A->>DB: Approve Student Registration
    T->>DB: Assign Exam to Student
    S->>T: "Log in & View Assigned Exams"
    S->>DB: "Start Exam (Fetch Questions)"
    S->>DB: "Submit Exam (Auto-Evaluation)"
    DB->>DB: "Calculate Score & Save Result"
    S->>DB: "View Results & Performance History"
    T->>DB: "View Class Performance Analytics"
```

### 🧮 3. Automated Result Calculation Logic
When a student clicks 'Submit', the system performs the following logic internally:

```mermaid
flowchart LR
    Start([Submit Exam]) --> Fetch[Fetch Correct Answers from DB]
    Fetch --> Loop{For Each Question}
    Loop --> Compare[Compare Student Choice vs Correct Option]
    Compare -- Match --> AddScore["Add Marks + Increment Correct Count"]
    Compare -- Mismatch --> IncWrong["Increment Wrong Count"]
    AddScore --> Next[Next Question?]
    IncWrong --> Next[Next Question?]
    Next -- Yes --> Loop
    Next -- No --> Calc["Calculate Percentage & Total Score"]
    Calc --> Save["Save to exam_results table"]
    Save --> End([Redirect to Dashboard])
```

---

## 📊 Database Architecture

The system uses a relational database to manage users, academic structures, and exam data.

```mermaid
erDiagram
    DEPARTMENTS ||--o{ SUBJECTS : "contains"
    DEPARTMENTS ||--o{ USERS : "belongs to"
    SUBJECTS ||--o{ EXAMS : "has"
    USERS ||--o{ EXAMS : "creates (Teacher)"
    EXAMS ||--o{ QUESTIONS : "contains"
    EXAMS ||--o{ EXAM_ASSIGNMENTS : "assigned to"
    USERS ||--o{ EXAM_ASSIGNMENTS : "receives (Student)"
    USERS ||--o{ EXAM_RESULTS : "achieves"
    EXAMS ||--o{ EXAM_RESULTS : "generates"
    EXAMS ||--o{ EXAM_ATTENDANCE : "tracks"
```

---

## 🚀 Setup & Installation

### Prerequisites
- **JDK 8 or higher**
- **MySQL Server**
- **Apache Tomcat 9.0** (optional if using the automated script)

### 1. Automated Setup (Recommended)
We provide a PowerShell script to automate the environment setup, database initialization, and deployment.

1. Open PowerShell as Administrator in the project root.
2. Run the script:
   ```powershell
   ./run_local.ps1
   ```
   *The script will automatically download Tomcat, initialize the MySQL database (`root/root`), compile the code, and start the server.*

### 2. Manual Setup
If you prefer manual configuration:
1. **Database**:
   - Create a database named `online_exam_system`.
   - Import `schema.sql` into your MySQL server.
   - Update `src/java/com/utils/DBConnection.java` with your MySQL credentials.
2. **Libraries**:
   - Ensure all JARs in the `lib` folder are added to your project's classpath.
3. **Deployment**:
   - Compile the Java files.
   - Place the contents of the `web` folder and the compiled classes (in `WEB-INF/classes`) into your Tomcat `webapps` directory.
   - Start Tomcat.

---

## 📖 How It Works

### MVC Architecture
- **Model**: Java classes representing data entities (though largely handled via JDBC in Servlets).
- **View**: JSP files for dynamic content rendering and HTML for static structure.
- **Controller**: Java Servlets handling business logic, user authentication, and data flow.

### Core Workflow
1. **Admin** sets up Departments and Subjects.
2. **Teachers/Students** register and wait for **Admin approval**.
3. **Teacher** creates an Exam and adds Questions.
4. **Teacher** assigns the Exam to specific Students.
5. **Student** logs in, sees the assigned exam on their dashboard, and completes it.
6. **System** calculates marks automatically upon submission.
7. **Both Teacher and Student** can view the generated results instantly.

---

## 🛡️ Default Credentials
- **Admin**:
  - Email: `admin@admin.com`
  - Password: `admin`

---

## 📁 Project Structure

```text
OnlineExamination/
├── src/java/com/controller/  # Servlets (Business Logic)
├── src/java/com/utils/       # DB Connection Utility
├── web/                      # JSP, HTML, CSS, JS
├── lib/                      # External Dependencies (JARs)
├── schema.sql                # Database Schema
├── build.xml                 # Ant Build Configuration
└── run_local.ps1             # Local Setup Automation Script
```

---

## 📝 License
This project is for educational purposes. Feel free to modify and adapt it for your needs.
