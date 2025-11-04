# Manufacturing Tracking System - Desktop App

## Cara Mudah Untuk Run Locally

### Windows
1. Double-click file: `start-app.bat`
2. Tunggu sikit, app akan open automatically
3. Done!

### Linux/Mac
1. Buka terminal di folder ini
2. Run: `bash start-app.sh`
3. Atau make it executable first: `chmod +x start-app.sh` then `./start-app.sh`
4. Done!

### Atau Guna NPM Command (Manual)
```bash
# First time setup - install dependencies
npm install
cd project && npm install && cd ..

# Run the app
npm start
```

## Apa Yang Akan Jadi?

1. Script akan auto check and install dependencies (kalau belum ada)
2. Vite dev server akan start automatically (background process)
3. Electron window akan open dengan app anda
4. Semua running locally di laptop - tak perlu internet untuk app itself

## Alternative: Run Tanpa Electron (Simpler!)

Kalau Electron tak boleh install atau ada masalah, boleh run direct je:

```bash
cd project
npm install
npm run dev
```

Then open browser manually ke: http://localhost:5173

Sama je functionality, cuma guna browser window instead of Electron window.

## Kalau Ada Masalah

### Electron Installation Failed (403 Error)
Kalau npm install Electron gagal dengan error 403:
1. Cuba guna alternative method di atas (run direct tanpa Electron)
2. Atau try install Electron globally: `npm install -g electron`
3. Atau check network/proxy settings

### Port 5173 Already in Use
Kalau ada error port already in use, kill dulu process yang guna port tu:
```bash
# Linux/Mac
lsof -ti:5173 | xargs kill -9

# Windows
netstat -ano | findstr :5173
taskkill /PID <PID_NUMBER> /F
```

### App Tak Open
- Make sure Node.js installed (version 18 atau above)
- Make sure npm installed
- Try delete `node_modules` folder and run setup again

## Features

- ✅ Desktop application window
- ✅ Auto-start Vite dev server
- ✅ Clean shutdown (kills background processes)
- ✅ Easy to use - just double-click
- ✅ Runs 100% locally

## Untuk Development

Kalau nak access via browser juga (optional):
- App running di http://localhost:5173
- Boleh open browser manually dan access URL tu
- Electron window dan browser boleh run simultaneously

## Notes

- App akan guna Production API: https://cpbackend5.azurewebsites.net/api
- Kalau nak guna local API, kena configure `.env` dalam folder `project/`
- Dev tools available - tekan F12 dalam Electron window (optional, boleh disable)
