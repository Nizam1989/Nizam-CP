#!/bin/bash

echo "==============================================="
echo "  Manufacturing Tracking System - Simple Mode"
echo "==============================================="
echo ""
echo "Starting React app (no Electron)..."
echo ""

# Check if node_modules exists in project folder
if [ ! -d "project/node_modules" ]; then
    echo "Installing dependencies..."
    cd project
    npm install
    cd ..
fi

echo ""
echo "Starting development server..."
echo "App will be available at: http://localhost:5173"
echo ""
echo "Press Ctrl+C to stop"
echo ""

cd project
npm run dev
