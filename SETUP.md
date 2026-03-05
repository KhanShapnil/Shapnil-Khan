# MediCare Medical System - Setup & Run Guide

## ✅ Quick Start (Windows)

Simply run:

```powershell
.\start.bat
```

This will automatically:
1. Check/Start MongoDB
2. Setup Python environment
3. Start ML Service (port 5001)
4. Start Backend (port 5000)
5. Start Frontend (port 5173)

Then open: **http://localhost:5173**

---

## 📋 Prerequisites

### Required:
- **Node.js 18+** (with npm)
  - [Download](https://nodejs.org)
  - Check: `node --version`

- **Python 3.10-3.12**
  - [Download](https://www.python.org)
  - Check: `python --version`

- **MongoDB** (one option):
  - **Option A: Local** - [Download mongod](https://www.mongodb.com/try/download/community)
  - **Option B: Docker** - [Download Docker Desktop](https://www.docker.com/products/docker-desktop)
  - **Option C: Cloud** - [MongoDB Atlas (free)](https://www.mongodb.com/cloud/atlas)

---

## 🚀 Full Manual Setup (if auto-script fails)

### Step 1: Install Dependencies

**Frontend:**
```powershell
npm install
```

**Backend:**
```powershell
cd src\backend
npm install
cd ..\..
```

**Python ML Service:**
```powershell
cd src\ml-service

# Create virtual environment
python -m venv .venv

# Activate it
.\.venv\Scripts\activate

# Install packages
pip install -r requirements.txt

# Back to root
cd ..\..
```

---

### Step 2: Start MongoDB

Choose your method:

**Option A: Local MongoDB (Windows)**
```powershell
# Create data directory
mkdir data\db

# Start MongoDB server
mongod --dbpath ./data/db
```

**Option B: Docker**
```powershell
docker run -d -p 27017:27017 --name medicare-mongo mongo:7.0
```

**Option C: MongoDB Atlas (Cloud)**
- Go to [atlas.mongodb.com](https://atlas.mongodb.com)
- Create free account
- Create a cluster
- Get connection string → paste into `src/backend/.env`
  ```
  MONGO_URI=mongodb+srv://user:password@cluster0.xxxxx.mongodb.net/medicare
  ```

---

### Step 3: Backend Environment Setup

**Create `src/backend/.env` file:**

```env
MONGO_URI=mongodb://localhost:27017/medicare
JWT_SECRET=your_secure_secret_key_here
NODE_ENV=development
ML_SERVICE_URL=http://localhost:5001
PORT=5000
```

**Seed sample data (one-time):**
```powershell
cd src\backend
node seed.js
cd ..\..
```

Expected output:
```
[SEED] Connected to MongoDB
[SEED] Cleared existing data
[SEED] Created 7 users
[SEED] Created student profiles
[SEED] Created medicines
[SEED] Created ambulances
[SEED] Created appointments
[SEED] Created prescriptions
```

---

### Step 4: Start ML Service

**Terminal 1 - ML Service:**
```powershell
cd src\ml-service

# Activate venv
.\.venv\Scripts\activate

# Set MongoDB URI
$env:MONGO_URI = "mongodb://localhost:27017/medicare"

# Start Flask app
python app.py
```

Expected output:
```
============================================================
🏥 MediCare ML Prediction Service
============================================================
✅ Loaded 90+ diseases from CSV
✅ Extracted 48 unique symptoms
✅ Synced 90 disease records to MongoDB
🧠 Training RandomForest model...
✅ Model trained successfully!
   - Estimators: 200
   - Features: 48
   - Classes: 90
👁️ Watching .../diseases.csv for changes
============================================================
 * Running on http://0.0.0.0:5001
```

---

### Step 5: Start Backend

**Terminal 2 - Backend:**
```powershell
cd src\backend
npm run dev
```

Expected output:
```
=============================================
 MEDICARE - Medical Command System Backend
=============================================
[SERVER]  Running on port 5000
[MODE]    development
[ML]      Service URL: http://localhost:5001
[DATABASE] MongoDB Connected: localhost
[DATABASE] Database: medicare
[DATABASE] Status: OPERATIONAL
=============================================
```

---

### Step 6: Start Frontend

**Terminal 3 - Frontend:**
```powershell
npm run dev
```

Expected output:
```
VITE v6.3.5

➜  Local:   http://localhost:5173/
```

---

## 🌐 Access the Application

Open your browser:

| Component | URL | Role |
|-----------|-----|------|
| **UI** | http://localhost:5173 | All |
| **Backend API** | http://localhost:5000 | Admin |
| **ML Service** | http://localhost:5001 | Admin |
| **Health Check** | http://localhost:5000/api/health | - |

---

## 🔐 Test Login Credentials

Created by `seed.js`:

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@medicare.edu | admin123 |
| Doctor | sarah.johnson@medicare.edu | doctor123 |
| Pharmacist | sarah.martinez@medicare.edu | pharma123 |
| Student | shapnil@medicare.edu | student123 |

---

## 🛠 Troubleshooting

### ❌ MongoDB Connection Error

**Problem:** `MongoServerError: connect ECONNREFUSED 127.0.0.1:27017`

**Solution:**
1. Check MongoDB is running:
   ```powershell
   tasklist | findstr mongod
   ```
2. If not running, start it:
   ```powershell
   mongod --dbpath ./data/db
   ```
3. Or use Docker:
   ```powershell
   docker run -d -p 27017:27017 mongo:7.0
   ```

---

### ❌ ML Service Not Available

**Problem:** `ML service is currently unavailable`

**Solution:**
1. Ensure ML service is running on port 5001
2. Check backend `.env` has correct `ML_SERVICE_URL`
3. Check ML service output for errors:
   ```powershell
   cd src\ml-service
   python app.py
   ```

---

### ❌ Python Virtual Environment Issues

**Problem:** `pip: command not found` or `ModuleNotFoundError`

**Solution:**
```powershell
# Recreate venv
cd src\ml-service
rmdir .venv /s /q
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
```

---

### ❌ Port Already in Use

**Problem:** `Address already in use :::5000` or `:::5173`

**Solution - Find and kill process:**

**For port 5000 (Backend):**
```powershell
netstat -ano | findstr :5000
taskkill /PID <PID> /F
```

**For port 5001 (ML Service):**
```powershell
netstat -ano | findstr :5001
taskkill /PID <PID> /F
```

**For port 5173 (Frontend):**
```powershell
netstat -ano | findstr :5173
taskkill /PID <PID> /F
```

---

### ❌ npm install Fails

**Solution:**
```powershell
# Clear cache
npm cache clean --force

# Update npm
npm install -g npm@latest

# Try again
npm install
```

---

## 📊 API Health Checks

### Frontend Health
```powershell
curl http://localhost:5173
```

### Backend Health
```powershell
curl http://localhost:5000/api/health
```

Returns:
```json
{
  "status": "OPERATIONAL",
  "database": "CONNECTED",
  "version": "1.0.0"
}
```

### ML Service Health
```powershell
curl http://localhost:5001/api/ml/health-check
```

Returns:
```json
{
  "status": "online",
  "model_loaded": true,
  "total_diseases": 90,
  "total_symptoms": 48
}
```

---

## 🗂️ Project Structure

```
MediCare Medical/
├── src/
│   ├── backend/                    # Express.js API
│   │   ├── server.js
│   │   ├── seed.js                # Initial DB data
│   │   ├── .env                   # Configuration
│   │   ├── models/                # MongoDB schemas
│   │   ├── routes/                # API endpoints
│   │   └── middleware/             # Auth, validation
│   │
│   ├── ml-service/                # Python Flask service
│   │   ├── app.py                 # ML API
│   │   ├── diseases.csv           # Training data
│   │   ├── requirements.txt       # Python deps
│   │   └── .venv/                 # Virtual env
│   │
│   └── pages/                      # React pages
│       ├── LoginPage.tsx
│       ├── AdminDashboard.tsx
│       ├── DoctorDashboard.tsx
│       └── ...
│
├── package.json                    # Frontend deps
├── vite.config.ts
├── start.bat                       # Windows startup
└── docker-compose.yml              # Optional Docker setup
```

---

## 🔄 Workflow Summary

1. **Local Windows Development:**
   ```powershell
   .\start.bat
   ```

2. **Check all services:**
   ```powershell
   curl http://localhost:5173
   curl http://localhost:5000/api/health
   curl http://localhost:5001/api/ml/health-check
   ```

3. **Access UI in browser:**
   ```
   http://localhost:5173
   ```

4. **Login with seeded credentials**

5. **Test features:**
   - Create appointment
   - Run ML diagnostic
   - Check medicines inventory
   - Manage ambulances

---

## 💾 Data Persistence

- **MongoDB collections:** users, students, appointments, prescriptions, medicines, ambulances, diseases
- **Diseases synced from:** `src/ml-service/diseases.csv` → MongoDB
- **Auto-reload:** If CSV changes, ML service auto-retrains

---

## 📝 Notes

- **Backend** needs MongoDB running
- **ML Service** needs Python dependencies installed
- **Frontend** is a Vite React app (no server needed separate)
- **All 3 must run** for full functionality
- **Ports:** 5173 (UI), 5000 (API), 5001 (ML), 27017 (DB)

---

## ✅ Success Checklist

- [ ] Node.js installed
- [ ] Python installed
- [ ] MongoDB running (local or Docker)
- [ ] `npm install` completed
- [ ] `src/backend/.env` created
- [ ] ML dependencies installed
- [ ] `seed.js` ran successfully
- [ ] All 3 services started
- [ ] http://localhost:5173 loads
- [ ] Can login with credentials

---

Need help? Check the logs:
- **ML:** `src/ml-service/ml.log`
- **Backend:** `src/backend/backend.log`
- **Frontend:** Check browser console (F12)

