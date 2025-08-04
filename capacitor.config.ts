import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.acopiapp.mobile',
  appName: 'acopiapp',
  webDir: 'out',
  server: {
    androidScheme: 'https'
  }
};

export default config;