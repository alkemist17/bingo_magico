import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'

export default defineConfig({
  plugins: [vue()],
  server: {
    port: 3000,
    host: '0.0.0.0',
    open: false, // Deshabilitar apertura automática del navegador
    watch: {
      usePolling: true // Necesario para Docker en algunos sistemas
    }
  }
}) 