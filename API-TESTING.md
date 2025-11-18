# Student Web Service - API Testing Guide

## Quick Start

### 1. Running the Application
```bash
cd d:\desktop\student-web-service
.\mvnw.cmd spring-boot:run
```
The application will start on `http://localhost:8080`

---

## API Endpoints

### Base URL
```
http://localhost:8080/api/students
```

### 1. Get All Students
- **Method:** GET
- **URL:** `http://localhost:8080/api/students`
- **Headers:** 
  - `Accept: application/json`
- **Response:**
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "1234567890",
    "gpa": 3.8
  },
  {
    "id": 2,
    "name": "Jane Smith",
    "email": "jane@example.com",
    "phone": "9876543210",
    "gpa": 3.9
  }
]
```

### 2. Get Student by ID
- **Method:** GET
- **URL:** `http://localhost:8080/api/students/1`
- **Headers:** 
  - `Accept: application/json`
- **Response:**
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "phone": "1234567890",
  "gpa": 3.8
}
```

### 3. Create New Student
- **Method:** POST
- **URL:** `http://localhost:8080/api/students`
- **Headers:** 
  - `Content-Type: application/json`
- **Body:**
```json
{
  "name": "Alex Johnson",
  "email": "alex@example.com",
  "phone": "5555555555",
  "gpa": 3.6
}
```
- **Response:** Returns the created student with assigned ID

### 4. Update Student
- **Method:** PUT
- **URL:** `http://localhost:8080/api/students/1`
- **Headers:** 
  - `Content-Type: application/json`
- **Body:**
```json
{
  "name": "John Doe Updated",
  "email": "john.updated@example.com",
  "phone": "1111111111",
  "gpa": 3.9
}
```
- **Response:** Returns the updated student

### 5. Delete Student
- **Method:** DELETE
- **URL:** `http://localhost:8080/api/students/2`
- **Response:** Returns `true` if deleted successfully

---

## Postman Collection Setup

### Import the Collection
1. Open Postman
2. Click **Import** button (top-left)
3. Select **File** tab
4. Choose `Student-API-Collection.postman_collection.json` from the project root
5. Click **Import**

### Using the Collection
- All endpoints are pre-configured
- Base URL is set to `http://localhost:8080`
- Sample request bodies are included for POST/PUT requests
- Simply select an endpoint and click **Send**

---

## Testing Steps in Postman

1. **Start the application** - Run `.\mvnw.cmd spring-boot:run`
2. **Import the collection** - Use the file included in this project
3. **Test GET All** - Click "Get All Students" and Send
4. **Test GET by ID** - Click "Get Student by ID" and Send
5. **Test POST** - Click "Create New Student", modify body if desired, and Send
6. **Test PUT** - Click "Update Student", modify body if desired, and Send
7. **Test DELETE** - Click "Delete Student" and Send

---

## Sample cURL Commands

### Get All Students
```bash
curl -X GET http://localhost:8080/api/students -H "Accept: application/json"
```

### Get Student by ID
```bash
curl -X GET http://localhost:8080/api/students/1 -H "Accept: application/json"
```

### Create Student
```bash
curl -X POST http://localhost:8080/api/students \
  -H "Content-Type: application/json" \
  -d '{"name":"Alex Johnson","email":"alex@example.com","phone":"5555555555","gpa":3.6}'
```

### Update Student
```bash
curl -X PUT http://localhost:8080/api/students/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"John Updated","email":"john.updated@example.com","phone":"1111111111","gpa":3.9}'
```

### Delete Student
```bash
curl -X DELETE http://localhost:8080/api/students/2
```

---

## Initial Sample Data

The API comes pre-loaded with 2 students:

| ID | Name | Email | Phone | GPA |
|----|------|-------|-------|-----|
| 1 | John Doe | john@example.com | 1234567890 | 3.8 |
| 2 | Jane Smith | jane@example.com | 9876543210 | 3.9 |

---

## Troubleshooting

**Port 8080 already in use?**
- Find the process: `Get-Process -Id (Get-NetTCPConnection -LocalPort 8080).OwningProcess`
- Kill it: `Stop-Process -Id <PID> -Force`

**Application won't start?**
- Check Java is installed: `java -version`
- Clean Maven cache: `.\mvnw.cmd clean`
- Rebuild: `.\mvnw.cmd clean install`
