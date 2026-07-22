const path = require('path');
const { ipcMain, app, BrowserWindow } = require('electron');
const grpc = require('@grpc/grpc-js');
const protoLoader = require('@grpc/proto-loader');

// ---- window ----
const { createMainWindow } = require('./window/createMainWindow');

// ---- viss ----
const { startViss } = require('./viss');

let mainWindow;
const isDev = !app.isPackaged;

// ---- emergency gRPC client (ref_app on port 50055) ----
const VALID_RPCS = [
  'SetToggleState', 'SetDoorState', 'SetWindowState',
  'SetLightState', 'SetDoorLockState', 'SetHazardState', 'SetBrakeState',
];

let emergencyClient = null;

try {
  const protoPath = path.join(__dirname, '..', 'ref_proto', 'emergency_toggle.proto');
  const packageDef = protoLoader.loadSync(protoPath);
  const grpcObject = grpc.loadPackageDefinition(packageDef);
  const addr = process.env.REF_APP_GRPC_TARGET || 'localhost:50055';
  emergencyClient = new grpcObject.emergency.EmergencyService(addr, grpc.credentials.createInsecure());
} catch (e) {
  console.error('[main] Failed to create emergency gRPC client:', e.message);
}

ipcMain.handle('vehicle-command', (_event, { rpc, isOn }) => {
  if (!emergencyClient) {
    return Promise.reject(new Error('Emergency gRPC client not available'));
  }
  if (!VALID_RPCS.includes(rpc)) {
    return Promise.reject(new Error(`Unknown RPC: ${rpc}`));
  }
  return new Promise((resolve, reject) => {
    emergencyClient[rpc]({ isOn: isOn }, (err) => {
      if (err) reject(err);
      else resolve();
    });
  });
});

async function onAppReady() {
  mainWindow = createMainWindow({ app, BrowserWindow, isDev });

  // Start subscribe
  startViss({ mainWindow: mainWindow });
}

app.whenReady().then(() => {
  onAppReady().catch((error) => {
    console.log('[main] Unexpected error in onAppReady:', error.message || error);
  });
});

ipcMain.on('client-event', (_event, msg) => {
  console.log('PUSH from renderer:', msg);
});
