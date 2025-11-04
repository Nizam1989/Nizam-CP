#!/bin/bash

echo "==============================================="
echo "  Manufacturing Tracking System - Desktop App"
echo "==============================================="
echo ""
echo "Starting application..."
echo ""

# Check if node_modules exists in root
if [ ! -d "node_modules" ]; then
    echo "Installing Electron dependencies..."
    npm install
fi

# Check if node_modules exists in project folder
if [ ! -d "project/node_modules" ]; then
    echo "Installing React app dependencies..."
    cd project
    npm install
    cd ..
fi

echo ""
echo "Launching desktop app..."
echo ""

npm start
