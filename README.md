
# 🏋️ FitPlanHub – Trainers & Users Fitness Platform

FitPlanHub is a fitness subscription platform where **certified trainers create fitness plans** and **users can browse, subscribe, and follow trainers**.
The project focuses on **backend logic, authentication, database relationships, and CRUD operations**.

---

## 🚀 Features

### 🔐 Authentication

* User & Trainer Signup/Login
* Secure password hashing with salt
* Session-based authentication
* Role-based access control (User / Trainer)

---

### 🧑‍🏫 Trainer Module

* Trainer Dashboard
* Create fitness plans
* Edit own plans
* Delete own plans
* View list of created plans

---

### 👤 User Module

* View all available fitness plans
* Preview plans without subscription
* Subscribe to plans (payment simulation)
* View subscribed plans
* Follow / Unfollow trainers
* Personalized feed from followed trainers

---

### 💳 Subscription & Payment

* Simulated payment gateway
* After payment, user gains full access to the plan
* Subscription stored in database

---

### 🔐 Access Control

* Only subscribed users can view full plan details
* Non-subscribers see:

  * Plan title
  * Trainer name
  * Price

---

## 🛠️ Tech Stack

| Layer    | Technology                        |
| -------- | --------------------------------- |
| Backend  | Java (Servlets, JDBC)             |
| Frontend | JSP, HTML, CSS, JavaScript        |
| Database | MySQL                             |
| Server   | Apache Tomcat                     |
| Security | Password hashing (SHA-256 + Salt) |

---

## 🗄️ Database Design

### Tables Used

#### `users`

* `id` (PK)
* `name`
* `email`
* `password_hash`
* `salt`
* `role` (user / trainer)
* `created_at`

#### `fitness_plans`

* `id` (PK)
* `title`
* `description`
* `price`
* `duration_days`
* `trainer_id` (FK → users.id)

#### `subscriptions`

* `id` (PK)
* `user_id` (FK → users.id)
* `plan_id` (FK → fitness_plans.id)
* `subscribed_at`

#### `trainer_followers`

* `user_id` (FK → users.id)
* `trainer_id` (FK → users.id)

---

### 🔗 Relationships

* **One Trainer → Many Plans**
* **User ↔ Plan** (Many-to-Many via subscriptions)
* **User ↔ Trainer** (Many-to-Many via followers)

---

## 🔁 Application Flow

### Landing Page

* View plan previews
* Login / Signup

### After Login

* **Trainer** → Trainer Dashboard
* **User** → View All Plans Page

### User Flow

1. Browse plans
2. Subscribe to plan
3. Simulated payment
4. Access full plan
5. Follow trainers
6. Personalized feed

### Trainer Flow

1. Login
2. Create plans
3. Manage plans

---

## 📁 Project Structure

```
FitPlanHub/
│
├── src/
│   ├── servlets/
│   │   ├── LoginServlet.java
│   │   ├── SignupServlet.java
│   │   ├── CreatePlanServlet.java
│   │   ├── EditPlanServlet.java
│   │   ├── DeletePlanServlet.java
│   │   ├── SubscribeServlet.java
│   │   ├── PaymentServlet.java
│   │   ├── FollowServlet.java
│   │   └── UserDashboardServlet.java
│   │
│   ├── utils/
│   │   └── PasswordUtil.java
│   │
│   └── db/
│       └── DBConnection.java
│
├── webapp/
│   ├── index.jsp
│   ├── login.jsp
│   ├── signup.jsp
│   ├── dashboard.jsp
│   ├── createPlan.jsp
│   ├── editPlan.jsp
│   ├── viewPlans.jsp
│   ├── payment.jsp
│   ├── mySubscriptions.jsp
│   └── userDashboard.jsp
│
├── WEB-INF/
│   └── web.xml
│
└── README.md
```

---

## ▶️ How to Run the Project

1. Install **Java JDK 8+**
2. Install **Apache Tomcat**
3. Install **MySQL**
4. Create database:

   ```sql
   CREATE DATABASE fitplanhub;
   ```
5. Import tables (users, fitness_plans, subscriptions, trainer_followers)
6. Update DB credentials in `DBConnection.java`
7. Deploy project on Tomcat
8. Open browser:

   ```
   http://localhost:8080/FitPlanHub
   ```

---

## 🎯 What This Project Tests

* Backend logic
* Database relationships
* Authentication & authorization
* CRUD operations
* Session handling
* Code structure & clarity




