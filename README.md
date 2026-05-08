# Update Manager System

A full-stack Java Dynamic Web Application developed using JSP, Servlets, JDBC, and MySQL for managing software updates efficiently through a centralized web interface.

---

## 📌 Project Overview

The **Update Manager System** is designed to help users check, download, install, and manage software updates through an easy-to-use web application. The system also provides administrative features for managing updates and monitoring user activities.

The project follows the **MVC (Model View Controller)** architecture and demonstrates core concepts of Java Full Stack Web Development.

---

# 🚀 Features

## 👤 User Module

* User Registration and Login
* Secure Authentication System
* Dashboard for Viewing Updates
* Check Available Updates
* Download Software Updates
* Install Updates
* View Installation History
* Session Management and Logout

## 🛠️ Admin Module

* Admin Dashboard
* Add and Manage Updates
* Monitor Installed Updates
* Manage User Records
* Track Update Activities

---

# 🧰 Technologies Used

| Category     | Technologies               |
| ------------ | -------------------------- |
| Frontend     | HTML, CSS, JavaScript, JSP |
| Backend      | Java Servlets, JDBC        |
| Database     | MySQL                      |
| Server       | Apache Tomcat              |
| IDE          | Eclipse / VS Code          |
| Architecture | MVC Architecture           |

---

# 📂 Project Structure

```text
UpdateManagerSystem/
│
├── src/
│   └── main/
│       ├── java/com/updatemanager/
│       │   ├── controller/
│       │   ├── dao/
│       │   ├── model/
│       │   └── util/
│       │
│       └── webapp/
│           ├── css/
│           ├── images/
│           ├── js/
│           ├── WEB-INF/
│           └── *.jsp
│
├── database/
│   └── update_manager_db.sql
│
├── README.md
├── .classpath
└── .project
```

---

# 📖 Modules Description

## 🔐 Authentication Module

Handles:

* User Registration
* User Login
* Session Handling
* Logout Functionality

---

## 📦 Update Management Module

Responsible for:

* Managing Available Updates
* Displaying Update Information
* Update Monitoring

---

## ⬇️ Download & Installation Module

Allows users to:

* Download Software Updates
* Install Updates
* Maintain Installation Records

---

## 📜 History Module

Maintains:

* Installed Update History
* User Activity Logs
* Update Tracking Records

---

## 🗄️ Database Connectivity Module

Uses JDBC for:

* Database Connection
* CRUD Operations
* Query Execution

---

# 🛢️ Database Setup

## Step 1: Install MySQL

Install and configure MySQL Server on your system.

---

## Step 2: Create Database

Create a database named:

```sql
update_manager_db
```

---

## Step 3: Import SQL File

Import the database script:

```text
database/update_manager_db.sql
```

---

## Step 4: Configure Database Connection

Open:

```text
src/main/java/com/updatemanager/util/DBConnection.java
```

Update database credentials:

```java
String url = "jdbc:mysql://localhost:3306/update_manager_db";
String username = "root";
String password = "your_password";
```

---

# ⚙️ How to Run the Project

## 1️⃣ Clone the Repository

```bash
git clone https://github.com/Alvas-College-of-Engineering/Implement-update-manager.git
```

---

## 2️⃣ Import into Eclipse

* Open Eclipse IDE
* Select:

```text
File → Import → Existing Projects into Workspace
```

* Browse and select the project folder.

---

## 3️⃣ Configure Apache Tomcat

* Install Apache Tomcat
* Add Tomcat Server in Eclipse
* Configure runtime environment

---

## 4️⃣ Add MySQL Connector

Ensure the following JAR exists:

```text
mysql-connector-j-9.7.0.jar
```

Location:

```text
WEB-INF/lib/
```

---

## 5️⃣ Run the Application

* Right-click the project
* Select:

```text
Run As → Run on Server
```

---

# 🖥️ Application Pages

* Home Page
* Login Page
* Registration Page
* Dashboard
* Admin Panel
* Update Check Page
* Download Page
* Installation Page
* History Page

---

# 🎯 Advantages

* Simple and User-Friendly Interface
* Efficient Update Management
* Secure Login System
* Centralized Update Control
* Organized Update History Tracking
* Easy Database Integration

---

# 🔮 Future Enhancements

* Email Notifications for Updates
* Real-Time Update Alerts
* Cloud Storage Integration
* Role-Based Access Control
* REST API Integration
* Responsive Mobile UI
* Automatic Update Scheduler

---

# 📚 Learning Outcomes

This project helped in understanding:

* Java Full Stack Development
* JSP and Servlet Integration
* JDBC Connectivity
* MVC Architecture
* Session Management
* CRUD Operations
* Database Design
* Dynamic Web Application Development

