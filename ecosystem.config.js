/**
 * PM2 Configuration for CITCS Backend
 * 
 * Production Deployment:
 * 1. Install PM2 globally: npm install -g pm2
 * 2. Start: pm2 start ecosystem.config.js --env production
 * 3. View logs: pm2 logs backend
 * 4. Monitor: pm2 monit
 * 5. Auto-restart on reboot: pm2 startup
 */

module.exports = {
  apps: [
    {
      name: "backend",
      script: "./backend/server.js",
      instances: 1, // Use 1 for development; increase for production load
      exec_mode: "cluster",
      env: {
        NODE_ENV: "development",
        DB_HOST: "127.0.0.1",
        DB_USER: "root",
        DB_PASS: "",
        DB_NAME: "citcs",
        PORT: 8000,
      },
      env_production: {
        NODE_ENV: "production",
        DB_HOST: process.env.DB_HOST || "127.0.0.1",
        DB_USER: process.env.DB_USER || "root",
        DB_PASS: process.env.DB_PASS || "",
        DB_NAME: process.env.DB_NAME || "citcs",
        PORT: 8000,
      },
      // Auto-restart on crash
      autorestart: true,
      // Max memory usage before restart (e.g., 300M)
      max_memory_restart: "300M",
      // Error log
      error_file: "./logs/backend-error.log",
      // Combined output log
      out_file: "./logs/backend-out.log",
      // Merge logs from multiple instances
      merge_logs: true,
      // Watch for changes and auto-reload (development only)
      watch: process.env.NODE_ENV !== "production" ? ["backend/"] : false,
      // Ignore patterns for watch
      ignore_watch: ["node_modules", "logs", ".git"],
      // Grace period for shutdown (ms)
      kill_timeout: 5000,
    },
  ],
};
