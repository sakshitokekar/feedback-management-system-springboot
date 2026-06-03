# 📝 Feedback Management System — Spring Boot
### Full-Stack Web Application | Spring Boot + MySQL + Vanilla JS

> **Built by [Sakshi Tokekar](https://github.com/sakshitokekar)**

---

## 🚀 What This Project Demonstrates

This project may look simple on the surface — but that's exactly the point. Every line was written **from scratch**, without frameworks like React or Hibernate hiding the complexity. This app proves:

- ✅ **I understand the full HTTP request lifecycle** — from a browser `fetch()` call hitting a REST endpoint, to a JDBC query writing to MySQL, and a JSON response rendering in the DOM.
- ✅ **I know how a Spring Boot app is structured** — Controller → Service → DAO → Database, with proper separation of concerns.
- ✅ **I handle real deployment concerns** — environment variables for secrets, Dockerized server, dynamic port config for cloud platforms.
- ✅ **I write clean, readable code** — no magic, no bloat, just fundamentals done right.

---

## 🛠️ Tech Stack

| Layer      | Technology                         |
|------------|------------------------------------|
| Frontend   | HTML5, CSS3, JavaScript (Fetch API)|
| Backend    | Java 17, Spring Boot 4.x           |
| Database   | MySQL (JDBC Template)              |
| Build      | Maven                              |
| Deployment | Docker, Environment Variables      |

---

## 📁 Project Structure

```
feedback-management-system-springboot/
├── client/
│   ├── index.html       # View all feedbacks (GET /getall)
│   ├── create.html      # Submit new feedback (POST /save)
│   └── mystyle.css      # Styling
├── server/
│   ├── src/main/java/com/sakshitokekar/Feedback/
│   │   ├── FeedbackApplication.java   # Entry point
│   │   ├── FeedbackController.java    # REST API layer
│   │   ├── FeedbackService.java       # Business logic layer
│   │   ├── FeedbackDAO.java           # Database access layer
│   │   └── Feedback.java             # Model / POJO
│   ├── src/main/resources/
│   │   └── application.properties    # Config (uses env vars)
│   └── Dockerfile                    # Container-ready
├── db.sql                            # Database setup script
├── .env.example                      # Environment variable template
├── .env                              # Local credentials (git ignored)
└── .gitignore
```

---

## ⚙️ How to Run Locally

### 1. Set up the Database
```sql
-- Run db.sql in your MySQL client
source db.sql;
```

### 2. Configure Environment Variables
```bash
# Copy the example file
cp .env.example .env

# Edit .env with your MySQL credentials
DB_USER=root
DB_PASSWORD=yourpassword
```

### 3. Run the Backend (Spring Boot)
```bash
cd server
mvn spring-boot:run
```
Server starts at `http://localhost:8080`

### 4. Open the Frontend
Open `client/index.html` in your browser.

---

## 🐳 Run with Docker

```bash
cd server
docker build -t feedback-management-system-springboot .
docker run -p 8080:8080 -e DB_USER=root -e DB_PASSWORD=yourpassword feedback-management-system-springboot
```

---

## 🔌 REST API Endpoints

| Method | Endpoint  | Description            | Request Body                          |
|--------|-----------|------------------------|---------------------------------------|
| POST   | `/save`   | Save new feedback      | `{"name":"John","feedback":"Great!"}` |
| GET    | `/getall` | Retrieve all feedbacks | —                                     |

---

## 💡 Key Learning Outcomes

- Implemented **RESTful API design** with Spring Boot `@RestController`
- Used **JDBC Template** for raw SQL — understanding what JPA/Hibernate abstracts away
- Applied **CORS configuration** (`@CrossOrigin`) for client-server communication
- Used **constructor injection** (not field injection) — best practice for testability
- Secured credentials using **environment variables** — never hardcoded
- Created a **multi-stage Dockerfile** for optimized production images

---

## 👩‍💻 About

**Sakshi Tokekar** — Java Backend Developer  
Passionate about building scalable backend systems and understanding technology from the ground up.

---

*This project is part of my hands-on Spring Boot learning journey.*
