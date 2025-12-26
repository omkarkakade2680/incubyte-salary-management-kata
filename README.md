# Incubyte Salary Management Kata (API)

## 📌 Overview

This is an **API-only Ruby on Rails application** built as part of the **Incubyte engineering hiring exercise**.

The application provides:

* Full **CRUD APIs for Employees**
* **Salary calculation** based on country-specific deduction rules
* **Salary metrics** endpoints for analytics
* **Test-driven development (TDD)** using RSpec
* Clean, production-ready code with meaningful commit history

---

## 🛠 Tech Stack

* **Ruby** 3.3+
* **Rails** 8.1 (API-only)
* **SQLite** (development & test)
* **RSpec** (testing)
* **Rubocop** (linting)

---

## 🚀 Getting Started

### 1️⃣ Clone the repository

```bash
git clone https://github.com/incubyte-hiring/incubyte-sm-kata-omkarkakade2680.git
cd <your-repo-directory>
```

### 2️⃣ Install dependencies

```bash
bundle install
```

### 3️⃣ Setup database

```bash
bin/rails db:create db:migrate db:seed
```

### 4️⃣ Run the test suite

```bash
bundle exec rspec
```

✅ Expected result:

```
13 examples, 0 failures
```

### 5️⃣ Start the server

```bash
bin/rails server
```

Server runs on:

```
http://localhost:3000
```

---

## 📚 API Endpoints

### Base URL

```
http://localhost:3000
```

---

## 👤 Employee CRUD APIs

### ➕ Create Employee

```bash
curl -X POST http://localhost:3000/employees \
  -H "Content-Type: application/json" \
  -d '{
    "employee": {
      "full_name": "Omkar Umesh Kakade",
      "job_title": "Developer",
      "country": "India",
      "salary": 50000
    }
  }'
```

---

### 📄 List All Employees

```bash
curl http://localhost:3000/employees
```

---

### 🔍 Get Employee by ID

```bash
curl http://localhost:3000/employees/1
```

---

### ✏️ Update Employee

```bash
curl -X PATCH http://localhost:3000/employees/1 \
  -H "Content-Type: application/json" \
  -d '{
    "employee": {
      "salary": 60000
    }
  }'
```

---

### ❌ Delete Employee

```bash
curl -X DELETE http://localhost:3000/employees/1
```

---

## 💰 Salary Calculation API

### Calculate Salary for an Employee

```bash
curl http://localhost:3000/employees/1/salary
```

### Example Response

```json
{
  "gross_salary": 50000,
  "deductions": 5000,
  "net_salary": 45000
}
```

### Deduction Rules

| Country       | Deduction |
| ------------- | --------- |
| India         | 10%       |
| United States | 12%       |
| Others        | 0%        |

---

## 📊 Salary Metrics APIs

### 📍 Metrics by Country

```bash
curl http://localhost:3000/employees/metrics?country=India
```

Response:

```json
{
  "country": "India",
  "min": 50000,
  "max": 70000,
  "avg": 60000
}
```

---

### 🧑‍💼 Metrics by Job Title

```bash
curl http://localhost:3000/employees/metrics?job_title=Developer
```

Response:

```json
{
  "job_title": "Developer",
  "avg": 60000
}
```

---

## 🧪 Testing (TDD)

* Strict **Test-Driven Development** followed
* RSpec request specs cover:

  * Employee CRUD operations
  * Salary calculation
  * Salary metrics endpoints
* Tests use an isolated **test database**
* No seed data is required for tests

Run tests:

```bash
bundle exec rspec
```

---

## 🤖 AI Usage (Transparency)

AI (ChatGPT) was used intentionally to:

* Scaffold Rails API structure
* Generate initial RSpec test cases
* Design controller and service-layer logic
* Improve README clarity and structure

All AI-generated code was:

* Reviewed manually
* Refactored where necessary
* Validated through tests and Rubocop

This ensured faster development **without compromising code quality**, aligned with Incubyte expectations.

---

## 🧹 Code Quality

* Rubocop-compliant formatting
* Clear separation of concerns
* Service object (`SalaryCalculator`) for business logic
* Meaningful commit history reflecting:

  **red → green → refactor**

---

## 📝 Notes and Assumptions

* `db/seeds.rb` directly imports employee records into the `employees` table.
* All salaries are assumed to be in the local currency of the employee's country.
* Deduction rules are fixed as per the table and do not consider additional local taxes.
* API responses are in JSON format.
* Employee `full_name`, `job_title`, `country`, and `salary` are mandatory fields for creating/updating an employee.

---

## ✅ Assignment Checklist

✔ Employee CRUD APIs
✔ Salary Calculation endpoint
✔ Salary Metrics endpoints
✔ SQLite persistence
✔ TDD with RSpec
✔ Production-ready structure
✔ Clear documentation

---
