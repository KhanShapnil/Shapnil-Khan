#!/bin/bash
# MediCare Auto-Startup Script

echo "=================================================="
echo "🏥 MediCare System - Auto Startup"
echo "=================================================="

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Check MongoDB
echo -e "${YELLOW}[1/4]${NC} Checking MongoDB connection..."
if mongod --version &>/dev/null; then
    echo -e "${GREEN}✅${NC} MongoDB installed"
    # Start MongoDB in background if not running
    if ! pgrep -x "mongod" > /dev/null; then
        echo "Starting MongoDB..."
        mongod --dbpath ./data/db --logpath ./data/mongod.log --fork
        sleep 2
    fi
else
    echo -e "${YELLOW}⚠️${NC} MongoDB not found locally. Using Docker instead:"
    docker run -d --name medicare-mongo -p 27017:27017 mongo:7.0 2>/dev/null || true
    sleep 3
fi

# Step 2: Check Python
echo -e "${YELLOW}[2/4]${NC} Checking Python environment..."
cd src/ml-service
if [ ! -d ".venv" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv .venv
fi
source .venv/bin/activate 2>/dev/null || source .venv/Scripts/activate 2>/dev/null
pip install -q -r requirements.txt
echo -e "${GREEN}✅${NC} Python dependencies ready"
cd ../..

# Step 3: Start ML Service
echo -e "${YELLOW}[3/4]${NC} Starting ML Service (port 5001)..."
cd src/ml-service
export MONGO_URI="mongodb://localhost:27017/medicare"
source .venv/bin/activate 2>/dev/null || source .venv/Scripts/activate 2>/dev/null
nohup python app.py > ml.log 2>&1 &
ML_PID=$!
echo -e "${GREEN}✅${NC} ML Service started (PID: $ML_PID)"
cd ../..

# Step 4: Start Backend
echo -e "${YELLOW}[4/4]${NC} Starting Backend Server (port 5000)..."
cd src/backend
nohup npm run dev > backend.log 2>&1 &
BACKEND_PID=$!
echo -e "${GREEN}✅${NC} Backend started (PID: $BACKEND_PID)"
cd ../..

# Step 5: Start Frontend
echo ""
echo "Starting Frontend (port 5173)..."
nohup npm run dev > frontend.log 2>&1 &
FE_PID=$!
echo -e "${GREEN}✅${NC} Frontend started (PID: $FE_PID)"

echo ""
echo "=================================================="
echo -e "${GREEN}🎉 All services started!${NC}"
echo "=================================================="
echo "📱 Frontend:  http://localhost:5173"
echo "🔧 Backend:   http://localhost:5000"
echo "🧠 ML Service: http://localhost:5001"
echo ""
echo "📊 Check logs:"
echo "   - ML:       src/ml-service/ml.log"
echo "   - Backend:  src/backend/backend.log"
echo "   - Frontend: frontend.log"
echo "=================================================="
