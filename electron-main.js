const { app, BrowserWindow } = require('electron');
const path = require('path');
const { spawn } = require('child_process');

let mainWindow;
let viteProcess;

function createWindow() {
  mainWindow = new BrowserWindow({
    width: 1400,
    height: 900,
    icon: path.join(__dirname, 'icon.png'),
    webPreferences: {
      nodeIntegration: false,
      contextIsolation: true,
      enableRemoteModule: false
    },
    title: 'Manufacturing Tracking System',
    autoHideMenuBar: false
  });

  // Load the React app
  mainWindow.loadURL('http://localhost:5173');

  // Open DevTools in development mode (optional - boleh comment kalau tak nak)
  // mainWindow.webContents.openDevTools();

  mainWindow.on('closed', function () {
    mainWindow = null;
  });

  // Show window when ready
  mainWindow.once('ready-to-show', () => {
    mainWindow.show();
  });
}

function startViteServer() {
  return new Promise((resolve, reject) => {
    console.log('Starting Vite development server...');

    viteProcess = spawn('npm', ['run', 'dev'], {
      cwd: path.join(__dirname, 'project'),
      shell: true,
      stdio: 'inherit'
    });

    viteProcess.on('error', (error) => {
      console.error('Failed to start Vite server:', error);
      reject(error);
    });

    // Wait a bit for server to start
    setTimeout(() => {
      console.log('Vite server should be ready...');
      resolve();
    }, 5000);
  });
}

app.on('ready', async () => {
  try {
    await startViteServer();
    createWindow();
  } catch (error) {
    console.error('Error starting app:', error);
    app.quit();
  }
});

app.on('window-all-closed', function () {
  // Kill Vite server when app closes
  if (viteProcess) {
    viteProcess.kill();
  }

  if (process.platform !== 'darwin') {
    app.quit();
  }
});

app.on('activate', function () {
  if (mainWindow === null) {
    createWindow();
  }
});

// Handle app termination
app.on('before-quit', () => {
  if (viteProcess) {
    viteProcess.kill();
  }
});
