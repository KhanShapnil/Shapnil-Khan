# ⚡ MediCare - 5 Minute Quick Start

## 📌 What You Need First

✅ Check you have:
- **Node.js** → `node --version` (should be 16+)
- **Python** → `python --version` (should be 3.10+)
- **Internet** → For cloud MongoDB Atlas

---

## 🎯 Do This Now (In Order)

### **STEP 1: Get MongoDB Atlas URL (2 minutes)**

1. Go: https://www.mongodb.com/cloud/atlas
2. Sign up (free)
3. Create cluster (takes 2-3 min, select "Shared" FREE option)
4. Create user with username `medicare_user` and password `MediCare2024Secure`
5. Whitelist your IP (Allow from Anywhere for dev)
6. Get connection string from Connect button

Should look like:
```
mongodb+srv://medicare_user:MediCare2024Secure@cluster0.abcd1234.mongodb.net/medicare?retryWrites=true&w=majority
```

Copy this URL.

---

### **STEP 2: Update Backend Config (1 minute)**

Open: `src/backend/.env`

Replace the MONGO_URI line with your URL from Step 1:

```env
MONGO_URI=mongodb+srv://medicare_user:MediCare2024Secure@cluster0.abcd1234.mongodb.net/medicare?retryWrites=true&w=majority
JWT_SECRET=your_super_secret_jwt_key_change_in_production_12345
NODE_ENV=development
ML_SERVICE_URL=http://localhost:5001
PORT=5000
```

**Save file.**

---

### **STEP 3: Install Backend Dependencies (1 minute)**

```powershell
cd "src\backend"
npm install
cd ..\..
```

---

### **STEP 4: Setup Python For ML Service (1 minute)**

```powershell
cd "src\ml-service"
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
cd ..\..
```

---

### **STEP 5: Seed Database (30 seconds)**

```powershell
cd "src\backend"
node seed.js
cd ..\..
```

You should see:
```
✅ [SEED] Created 7 users
✅ [SEED] Created student profiles
✅ [SEED] Created medicines
✅ [SEED] Created ambulances
✅ [SEED] Created appointments
```

---

## 🚀 Now Start Everything (3 terminals)

### **Terminal 1: ML Service**

```powershell
cd "src\ml-service"
.\.venv\Scripts\activate
python app.py
```

Wait for:
```
✅ ML Service initialized successfully!
 * Running on http://0.0.0.0:5001
```

---

### **Terminal 2: Backend API**

```powershell
cd "src\backend"
npm run dev
```

Wait for:
```
[SERVER]  Running on port 5000
[DATABASE] MongoDB Connected
```

---

### **Terminal 3: Frontend UI**

```powershell
npm run dev
```

Wait for:
```
➜  Local:   http://localhost:5173/
```

---

## ✅ You're Done!

Open: **http://localhost:5173**

Login with:
- **Email**: `admin@medicare.edu`
- **Password**: `admin123`

---

## 🎮 Test It Works

1. Login ✅
2. Go to any dashboard ✅
3. Try ML Diagnostic (brain icon) ✅
4. Add symptoms → Get prediction ✅

---

## ⚠️ Common Issues

| Error | Fix |
|-------|-----|
| `ECONNREFUSED 27017` | MongoDB not connected. Check MONGO_URI in .env |
| `pip: command not found` | Python not installed or PATH issue |
| `Port already in use` | Another app using 5000/5001/5173. Try again in 10 sec. |
| `Cannot find module` | Run `npm install` again |

---

## 📞 Quick Help

Run from project root to test everything:

```powershell
# Test MongoDB
curl https://mongodb-atlas-api.test.com

# Test Backend
curl http://localhost:5000/api/health

# Test ML Service
curl http://localhost:5001/api/ml/health-check

# Test UI
start http://localhost:5173
```

---

## 📚 Full Documentation

See: `SETUP.md` for detailed troubleshooting & options

---

**That's it! You now have:**
- ✅ Full-stack medical system
- ✅ Machine learning disease prediction
- ✅ Database synced with MongoDB
- ✅ 90+ diseases in training data
- ✅ Role-based access (student/doctor/admin)

🎉 **Complete and working!**
