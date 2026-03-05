node --# 📖 MediCare - Complete Step-by-Step Setup

This guide will get you from zero to fully running system in ~15 minutes.

---

## ✅ Prerequisites Check

Before starting, verify you have these installed:

```powershell
# Check Node.js
node --version
# Should show: v18.x.x or higher

# Check NPM
npm --version
# Should show: 9.x.x or higher

# Check Python
python --version
# Should show: 3.10.x or higher
```

If any show "command not found", install from:
- Node.js: https://nodejs.org (choose LTS)
- Python: https://www.python.org

---

## 🏗️ Part 1: Setup Database (5 minutes)

### 1A. Create MongoDB Atlas Account

Since you don't have Docker or local MongoDB:

1. Go to: **https://www.mongodb.com/cloud/atlas**
2. Click blue **"Try Free"** button
3. Sign up with your email
4. Check your email and verify

### 1B. Create Your Cluster

5. You're in "Clusters" section, click **"Build a Database"**
6. Select **"Shared"** (it says FREE)
7. From dropdown, select region nearest to you (default is fine)
8. Click **"Create"** button
9. Wait 2-3 minutes (watch the spinner)

### 1C. Create Database User

10. Left sidebar → **"Database Access"**
11. Click **"Add New Database User"**
12. Fill in:
    - **Username**: `medicare_user`
    - **Password**: `MediCare2024Secure` (YES, use this exact password for now)
    - **Database User Privileges**: Select "Read and write to any database"
13. Click **"Add User"** button

### 1D. Allow Network Access

14. Left sidebar → **"Network Access"**
15. Click **"Add IP Address"**
16. Click **"Allow Access from Anywhere"** (safe for development)
17. Click **"Confirm"**

### 1E. Get Connection String

18. Go back to **"Clusters"**
19. Click your cluster name
20. Click **"Connect"** button
21. Select **"Drivers"** tab
22. Select **Node.js** from dropdown
23. **Copy** the connection string that looks like:
```
mongodb+srv://medicare_user:MediCare2024Secure@cluster0.xxxxx.mongodb.net/myFirstDatabase?retryWrites=true&w=majority
```

Change `myFirstDatabase` to `medicare` in the copied string, so:
```
mongodb+srv://medicare_user:MediCare2024Secure@cluster0.xxxxx.mongodb.net/medicare?retryWrites=true&w=majority
```

Keep this copied (you need it in next step).

---

## 🛠️ Part 2: Setup Project Files (5 minutes)

### 2A. Install Frontend Dependencies

Open PowerShell, go to project root:

```powershell
cd "d:\MediCare Medical"
npm install
```

This takes 1-2 minutes. You'll see lots of lines. Wait until you see:
```
added XXX packages, audited YYY packages in ZZsec
```

### 2B. Install Backend Dependencies

```powershell
cd src\backend
npm install
cd ..\..
```

(This goes back to root after)

### 2C. Create Backend Configuration File

Using any text editor (Notepad is fine):

1. Open: `src/backend/.env` (it should already exist)
2. Replace ALL content with:

```env
MONGO_URI=mongodb+srv://medicare_user:MediCare2024Secure@cluster0.xxxxx.mongodb.net/medicare?retryWrites=true&w=majority
JWT_SECRET=secure_jwt_secret_key_for_development_only_change_in_production
NODE_ENV=development
ML_SERVICE_URL=http://localhost:5001
PORT=5000
```

Replace `cluster0.xxxxx` with the part from your URL (Step 1E).

3. **Save the file** (Ctrl+S)

### 2D. Setup Python Environment

```powershell
cd src\ml-service
python -m venv .venv
```

This creates a `.venv` folder. Wait for it to complete.

### 2E. Activate Python Environment

```powershell
.\.venv\Scripts\activate
```

Your command line should now show `(.venv)` at the beginning. This means Python virtual environment is activated.

### 2F. Install Python Dependencies

```powershell
pip install -r requirements.txt
```

This installs Flask, pandas, scikit-learn, pymongo, and watchdog. Takes 2-5 minutes depending on internet speed.

You should see lines like:
```
Collecting Flask==3.0.0
Successfully installed flask-3.0.0 ...
```

When done, you'll see:
```
Successfully installed XXX packages
```

---

## 🌱 Part 3: Seed Database (2 minutes)

Still in same PowerShell (with Python activated):

```powershell
cd ..\..\src\backend
node seed.js
```

You should see output like:
```
✅ Connected to MongoDB
✅ Cleared existing data
✅ Created 7 users
✅ Created student profiles
✅ Created medicines
✅ Created ambulances
✅ Created 4 appointments
✅ Created prescriptions
```

If you see ANY errors mentioning "ECONNREFUSED" or "authentication failed", check:
1. Your MONGO_URI in `.env` is correct
2. MongoDB Atlas credentials are right (username, password, cluster name)

---

## 🚀 Part 4: Start All Services (5 minutes)

**Important**: You need **3 separate PowerShell windows** for this. Open three PowerShell windows.

### 4A. Window 1: ML Service

In PowerShell window 1:

```powershell
cd "d:\MediCare Medical\src\ml-service"
.\.venv\Scripts\activate
python app.py
```

Wait for output like:
```
✅ Loaded 90+ diseases from CSV
✅ Extracted 48 unique symptoms
✅ Synced XX disease records to MongoDB
✅ Model trained successfully!
👁️ Watching .../diseases.csv for changes
 * Running on http://0.0.0.0:5001
```

**Don't close this window!**

### 4B. Window 2: Backend Server

In PowerShell window 2:

```powershell
cd "d:\MediCare Medical\src\backend"
npm run dev
```

Wait for output like:
```
[DATABASE] MongoDB Connected: xxxxx
[DATABASE] Status: OPERATIONAL
[SERVER] Running on port 5000
```

**Don't close this window!**

### 4C. Window 3: Frontend

In PowerShell window 3:

```powershell
cd "d:\MediCare Medical"
npm run dev
```

Wait for output with:
```
➜  Local:   http://localhost:5173/
```

**Don't close this window!**

---

## ✅ Step 5: Access Your Application

### 5A. Open Browser

Open your web browser and go to:
```
http://localhost:5173
```

You should see MediCare login page.

### 5B. Login

Use these credentials:

- **Email**: `admin@medicare.edu`
- **Password**: `admin123`

You should be logged in!

### 5C. Test ML Feature

1. Click the brain icon (🧠) in the dashboard
2. Click "Add Symptom"
3. Select symptoms (e.g., "Fever" and "Cough")
4. Click "Predict Disease"
5. See AI prediction with confidence score

---

## 🎉 Success!

You now have:

✅ **React Frontend** running on port 5173
✅ **Node.js Backend API** running on port 5000
✅ **Python ML Service** running on port 5001
✅ **MongoDB Atlas Database** in cloud
✅ **ML Model** trained on 90+ diseases
✅ **Role-based system** (Student/Doctor/Admin)

All services working together!

---

## 📊 Verify Everything Works

### Check Frontend
```powershell
curl http://localhost:5173
```

### Check Backend Health
```powershell
curl http://localhost:5000/api/health
```

You should see:
```json
{
  "status": "OPERATIONAL",
  "database": "CONNECTED"
}
```

### Check ML Service
```powershell
curl http://localhost:5001/api/ml/health-check
```

You should see:
```json
{
  "status": "online",
  "model_loaded": true,
  "total_diseases": 90
}
```

---

## 🆘 Troubleshooting

### Problem: MongoDB Connection Error

**Error**: `ECONNREFUSED` or `authentication failed`

**Solution**:
1. Check .env file has correct password (`MediCare2024Secure`)
2. Verify MongoDB Atlas user was created
3. Check IP address is whitelisted (should show 0.0.0.0/0)
4. In MongoDB Atlas, go Clusters → Connect → verify connection string

### Problem: Python pip install Failed

**Error**: `Visual C++ build tools required`

**Solution**:
```powershell
# Try easier install method
python -m pip install --upgrade pip
pip install pandas numpy scikit-learn flask flask-cors pymongo watchdog --no-build-isolation
```

### Problem: Port Already in Use

**Error**: `Address already in use :::5000`

**Solution**:
```powershell
# Find what's using the port
netstat -ano | findstr :5000

# Kill that process (replace PID with number from above)
taskkill /PID 12345 /F

# Then try starting again
```

### Problem: Node modules issue

**Error**: `Cannot find module`

**Solution**:
```powershell
cd "d:\MediCare Medical"
npm install

cd src\backend
npm install
cd ..\..
```

---

## 📁 What Got Installed

After all steps, you have:

```
d:\MediCare Medical\
├── node_modules/                 (Frontend deps)
├── src\
│   ├── backend\
│   │   ├── node_modules/        (Backend deps)
│   │   └── .env                 (Your config)
│   └── ml-service\
│       └── .venv/               (Python environment)
└── ...
```

---

## 🔄 Next Time You Start

You can skip steps 1-3. Just run:

**Window 1**:
```powershell
cd "d:\MediCare Medical\src\ml-service"
.\.venv\Scripts\activate
python app.py
```

**Window 2**:
```powershell
cd "d:\MediCare Medical\src\backend"
npm run dev
```

**Window 3**:
```powershell
cd "d:\MediCare Medical"
npm run dev
```

Then open: http://localhost:5173

---

## 💡 Pro Tips

1. **Save your MongoDB connection string** somewhere safe
2. **Keep MongoDB Atlas tab open** for troubleshooting
3. **Don't close the three PowerShell windows** while developing
4. **Use Ctrl+C** in any window to stop that service
5. **Changes to .tsx files** auto-reload in browser
6. **Changes to diseases.csv** auto-retrain ML model

---

## 📞 All Login Credentials

Created by `seed.js`:

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@medicare.edu | admin123 |
| Doctor | sarah.johnson@medicare.edu | doctor123 |
| Doctor | michael.chen@medicare.edu | doctor123 |
| Pharmacist | sarah.martinez@medicare.edu | pharma123 |
| Student | shapnil@medicare.edu | student123 |
| Student | emma.wilson@medicare.edu | student123 |
| Student | michael.brown@medicare.edu | student123 |

---

## ✨ You're All Set!

Your complete medical system is now running. Start building! 🚀

