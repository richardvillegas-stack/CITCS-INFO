#!/usr/bin/env node
/**
 * CITCS Connect - Database Setup Script
 * 
 * This script:
 * 1. Checks if MySQL is running
 * 2. Creates the database if it doesn't exist
 * 3. Loads the schema
 * 4. Creates a default admin user
 * 
 * Usage: node setup-database.js
 */

import mysql from "mysql2";
import crypto from "crypto";
import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Colors for terminal output
const colors = {
  reset: "\x1b[0m",
  green: "\x1b[32m",
  red: "\x1b[31m",
  yellow: "\x1b[33m",
  blue: "\x1b[34m",
  cyan: "\x1b[36m",
};

function log(message, color = "reset") {
  console.log(`${colors[color]}${message}${colors.reset}`);
}

// SHA256 hash function (same as backend)
function sha256(input) {
  return crypto.createHash("sha256").update(String(input)).digest("hex");
}

async function setupDatabase() {
  log("\n================================================================", "cyan");
  log("   CITCS Connect - Database Setup Script", "cyan");
  log("================================================================\n", "cyan");

  // Test MySQL connection
  log("Step 1: Checking MySQL connection...", "blue");
  const connection = mysql.createConnection({
    host: process.env.DB_HOST || "127.0.0.1",
    user: process.env.DB_USER || "root",
    password: process.env.DB_PASS || "",
  });

  connection.connect((err) => {
    if (err) {
      log("✗ MySQL connection failed!", "red");
      log(`  Error: ${err.message}`, "red");
      log(
        "\n  Please ensure:",
        "yellow"
      );
      log("  1. XAMPP is running (start from XAMPP Control Panel)", "yellow");
      log("  2. MySQL service is started", "yellow");
      log("  3. MySQL is accessible on 127.0.0.1:3306", "yellow");
      log("\n  If you just started MySQL, wait 5-10 seconds and try again.\n", "yellow");
      process.exit(1);
    }

    log("✓ MySQL connection successful!\n", "green");

    // Create database
    log("Step 2: Creating database (if it doesn't exist)...", "blue");
    connection.query("CREATE DATABASE IF NOT EXISTS citcs", (err) => {
      if (err) {
        log("✗ Failed to create database", "red");
        log(`  Error: ${err.message}`, "red");
        connection.end();
        process.exit(1);
      }
      log("✓ Database ready (citcs)\n", "green");

      // Select database
      connection.changeUser({ database: "citcs" }, (err) => {
        if (err) {
          log("✗ Failed to select database", "red");
          connection.end();
          process.exit(1);
        }

        // Load schema
        log("Step 3: Loading database schema...", "blue");
        const schemaPath = path.join(__dirname, "database_schema.sql");
        const schema = fs
          .readFileSync(schemaPath, "utf8")
          .split(";")
          .filter((statement) => statement.trim());

        let completed = 0;
        const total = schema.length;

        schema.forEach((statement) => {
          connection.query(statement, (err) => {
            if (err) {
              // Ignore some expected errors
              if (
                !err.message.includes("Duplicate entry") &&
                !err.message.includes("already exists")
              ) {
                console.error("SQL Error:", err.message);
              }
            }
            completed++;

            if (completed === total) {
              log("✓ Database schema loaded\n", "green");
              createAdminUser();
            }
          });
        });
      });
    });

    function createAdminUser() {
      log("Step 4: Setting up default admin user...", "blue");

      const adminEmail = "citcsinfo2026@gmail.com";
      const adminPassword = "Admin@123";
      const adminName = "CITCS Administrator";
      const passwordHash = sha256(adminPassword);

      // First, delete any existing user with this email
      const deleteQuery = "DELETE FROM users WHERE email = ?";
      connection.query(deleteQuery, [adminEmail], (err) => {
        if (err && !err.message.includes("no such table")) {
          console.warn("Warning during cleanup:", err.message);
        }

        // Insert new admin user
        const insertQuery =
          "INSERT INTO users (name, email, password, role, is_active) VALUES (?, ?, ?, ?, ?)";
        const adminValues = [adminName, adminEmail, passwordHash, "super_admin", 1];

        connection.query(insertQuery, adminValues, (err) => {
          if (err) {
            log("✗ Failed to create admin user", "red");
            log(`  Error: ${err.message}`, "red");
            connection.end();
            process.exit(1);
          }

          log("✓ Admin user created\n", "green");
          showAdminCredentials(adminEmail, adminPassword);
          finishSetup();
        });
      });
    }

    function showAdminCredentials(email, password) {
      log("================================================================", "cyan");
      log("   Admin User Credentials", "cyan");
      log("================================================================", "cyan");
      log(`\nEmail:    ${email}`, "yellow");
      log(`Password: ${password}\n`, "yellow");
      log("⚠️  IMPORTANT: ", "red");
      log("  - Change this password after your first login!", "red");
      log("  - Never use this password in production!", "red");
      log("  - Keep these credentials safe!\n", "red");
    }

    function finishSetup() {
      log("================================================================", "cyan");
      log("   Setup Complete! ✓", "green");
      log("================================================================\n", "cyan");

      log("Next steps:", "blue");
      log("1. Run the dev server: npm run dev:all", "cyan");
      log("2. Open: http://127.0.0.1:5173/admin/login", "cyan");
      log(
        "3. Login with the credentials above",
        "cyan"
      );
      log("4. Change your password immediately", "cyan");
      log("\nFor Windows users, you can also double-click:", "blue");
      log("   START-DEVELOPMENT.bat", "cyan");
      log("\nIf you have any issues, check the documentation:", "blue");
      log("   SETUP-SUMMARY.md - Complete setup overview", "cyan");
      log("   STARTUP-GUIDE.md - Detailed startup instructions", "cyan");
      log("   QUICK-START.md - Quick reference\n", "cyan");

      connection.end(() => {
        process.exit(0);
      });
    }
  });
}

// Run setup
setupDatabase().catch((err) => {
  log(`Error: ${err.message}`, "red");
  process.exit(1);
});
