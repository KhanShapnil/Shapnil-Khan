# 🚀 Quick MongoDB Atlas Setup (No Installation Needed!)

## Step 1: Create Free MongoDB Atlas Account

1. Go to **https://www.mongodb.com/cloud/atlas**
2. Click **"Try Free"** → Sign up with email
3. Create password → Verify email

---

## Step 2: Create Your First Cluster

After login:

1. Click **"Create"** (green button)
2. Choose **"Shared"** (FREE - $0/month) ✅
3. Select **Region**: US East (N. Virginia) or closest to you
4. Click **"Create Cluster"**
5. Wait 2-3 minutes for cluster to be ready

---

## Step 3: Create Database Access Credentials

1. Go **"Database Access"** (left sidebar)
2. Click **"Add New Database User"**
   - **Username**: `medicare_user`
   - **Password**: `MediCare2024Secure` (copy this!)
   - **Database**: None (all)
3. Click **"Add User"**

---

## Step 4: Allow Network Access

1. Go **"Network Access"** (left sidebar)
2. Click **"Add IP Address"**
3. Select **"Allow Access from Anywhere"** (for development only)
4. Click **"Confirm"**

---

## Step 5: Get Your Connection String

1. Go back **"Clusters"**
2. Click your cluster → **"Connect"**
3. Choose **"Drivers"** → **Node.js** → version **4.0 or later**
4. Copy the connection string:

```
mongodb+srv://medicare_user:MediCare2024Secure@cluster0.xxxxx.mongodb.net/medicare?retryWrites=true&w=majority
```

Replace:
- `xxxxx` may already be there
- `<password>` → `MediCare2024Secure`
- `myFirstDatabase` → `medicare`

---

## Step 6: Update Your .env File

Open `src/backend/.env` and replace:

```env
MONGO_URI=mongodb+srv://medicare_user:MediCare2024Secure@cluster0.xxxxx.mongodb.net/medicare?retryWrites=true&w=majority
JWT_SECRET=your_secure_jwt_secret_key_here_change_in_production
NODE_ENV=development
ML_SERVICE_URL=http://localhost:5001
PORT=5000
```

(Use YOUR connection string from Step 5)

---

## ✅ Now Your System is Ready!

Run from root directory:

```powershell
# Terminal 1 - ML Service
cd src\ml-service
.\.venv\Scripts\activate
set MONGO_URI=mongodb+srv://medicare_user:MediCare2024Secure@cluster0.xxxxx.mongodb.net/medicare?retryWrites=true&w=majority
python app.py

# Terminal 2 - Backend
cd src\backend
npm run dev

# Terminal 3 - Frontend
cd d:\MediCare Medical
npm run dev
```

Then open: **http://localhost:5173**

---

## 🔒 Security Notes

- **Development**: Free plan is fine
- **Production**: Use IP whitelist, rotate passwords
- Atlas has 512 MB free storage (plenty for testing)

---

## ❓ Troubleshooting

### "Authentication failed"
- Check MongoDB user credentials in connection string
- Verify password is correct

### "Server Selection Timeout"
- Check internet connection
- Verify IP has been whitelisted

### "Database does not exist"
- First seed will auto-create: `node seed.js`

---

**⏱️ Takes ~5 minutes total setup time**

Once done, you'll have:
- ✅ Cloud MongoDB (free)
- ✅ Full backend connectivity
- ✅ ML service with CSV sync
- ✅ React UI ready to use

