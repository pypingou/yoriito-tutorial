
const path = require('path');
const { contextBridge, ipcRenderer } = require('electron');

const projectName = 'widget-3d-car-unity';

const isDev = process.argv.includes('--isDev=true');
const buildDir = isDev
  ? path.join(__dirname, 'Build')
  : path.join(process.resourcesPath, 'Build');

contextBridge.exposeInMainWorld('unityConfig', {
  buildUrl: buildDir,
  loaderUrl: path.join(buildDir, `${projectName}.loader.js`)
});

contextBridge.exposeInMainWorld('electronAPI', {
  onSendToUnity: (callback) => {
    ipcRenderer.on('send-to-unity', (_event, cmd) => callback(cmd));
  },
  sendVehicleCommand: (rpc, isOn) => {
    return ipcRenderer.invoke('vehicle-command', { rpc, isOn });
  }
});
