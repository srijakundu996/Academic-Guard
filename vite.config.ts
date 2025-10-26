import { defineConfig } from "vite";
import react from "@vitejs/plugin-react-swc";
import path from "path";

// Enable polling to improve file watching reliability on networked/cloud folders (e.g., OneDrive)
export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      "@": path.resolve(__dirname, "./src"),
    },
  },
  server: {
    watch: {
      usePolling: true,
      interval: 300,
    },
    port: 5173,
    strictPort: false,
  },
});