# Python Backend for Banking Project

This project is a backend system for a banking application, developed in Python. It includes an API for customer search, database integration, and infrastructure as code using Terraform on GCP.

## Project Structure

- `src/`: Contains the main application code.
- `tests/`: Contains the tests for the application.
- `terraform/`: Contains the Terraform scripts for infrastructure deployment.
- `README.md`: This file.

## Testing the API
To run the server locally:
```powershell
.\venv\Scripts\uvicorn.exe src.main:app --reload
```
You can then access the interactive Swagger UI documentation directly navigating to **[http://localhost:8000/docs](http://localhost:8000/docs)**.

### Examples of API Invocation (via Command Line)

#### 1. Create a Customer (POST)
**Path**: `POST /customers/`
```powershell
# PowerShell
Invoke-RestMethod -Uri http://localhost:8000/customers/ -Method Post -Body '{"name": "John Doe", "email": "johndoe@example.com", "phone": "123-456-7890"}' -ContentType "application/json"

# curl
curl -X 'POST' 'http://localhost:8000/customers/' -H 'Content-Type: application/json' -d '{"name": "John Doe", "email": "johndoe@example.com", "phone": "123-456-7890"}'
```

#### 2. Get/Search Customers (GET)
**Path**: `GET /customers/search`
```powershell
# PowerShell
Invoke-RestMethod -Uri "http://localhost:8000/customers/search?name=John" -Method Get

# curl
curl -X 'GET' 'http://localhost:8000/customers/search?name=John'
```

#### 3. Get a specific Customer (GET)
**Path**: `GET /customers/{id}`
```powershell
# PowerShell
Invoke-RestMethod -Uri http://localhost:8000/customers/1 -Method Get

# curl
curl -X 'GET' 'http://localhost:8000/customers/1'
```

#### 4. Update a Customer (PUT)
**Path**: `PUT /customers/{id}`
```powershell
# PowerShell
Invoke-RestMethod -Uri http://localhost:8000/customers/1 -Method Put -Body '{"name": "John Smith", "email": "johnsmith@example.com", "phone": "098-765-4321"}' -ContentType "application/json"

# curl
curl -X 'PUT' 'http://localhost:8000/customers/1' -H 'Content-Type: application/json' -d '{"name": "John Smith", "email": "johnsmith@example.com", "phone": "098-765-4321"}'
```

#### 5. Delete a Customer (DELETE)
**Path**: `DELETE /customers/{id}`
```powershell
# PowerShell
Invoke-RestMethod -Uri http://localhost:8000/customers/1 -Method Delete

# curl
curl -X 'DELETE' 'http://localhost:8000/customers/1'
```
