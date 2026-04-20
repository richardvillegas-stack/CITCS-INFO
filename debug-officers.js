#!/usr/bin/env node
/**
 * Debug script to check if officers exist in the database
 * Usage: node debug-officers.js
 */

import mysql from 'mysql2/promise';

async function debugOfficers() {
  const pool = mysql.createPool({
    host: process.env.DB_HOST || '127.0.0.1',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASS || '',
    database: process.env.DB_NAME || 'citcs',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0,
  });

  try {
    console.log('\n=== CITCS Officers Debug Script ===\n');

    // Check if table exists
    console.log('1. Checking if organization_officers table exists...');
    const connection = await pool.getConnection();
    const [tableResult] = await connection.execute(
      "SELECT COUNT(*) as count FROM information_schema.TABLES WHERE TABLE_SCHEMA = ? AND TABLE_NAME = 'organization_officers'",
      ['citcs']
    );
    
    if (tableResult[0].count === 0) {
      console.log('   ✗ Table does NOT exist');
      console.log('   Please run: node setup-database.js\n');
      connection.release();
      await pool.end();
      return;
    }
    console.log('   ✓ Table exists\n');

    // Check table structure
    console.log('2. Table structure:');
    const [columns] = await connection.execute('DESCRIBE organization_officers');
    columns.forEach(col => {
      console.log(`   - ${col.Field}: ${col.Type} ${col.Null === 'NO' ? 'NOT NULL' : 'NULL'}`);
    });
    console.log();

    // Count officers
    console.log('3. Counting officers...');
    const [countResult] = await connection.execute('SELECT COUNT(*) as total FROM organization_officers');
    const totalOfficers = countResult[0].total;
    console.log(`   Total officers: ${totalOfficers}\n`);

    if (totalOfficers === 0) {
      console.log('   ⚠ No officers found in database!');
      console.log('   Please upload officers through the admin panel.\n');
      connection.release();
      await pool.end();
      return;
    }

    // Display officers
    console.log('4. Officers in database:');
    const [officers] = await connection.execute(`
      SELECT id, name, position, organization_assigned, image_path, created_at 
      FROM organization_officers 
      ORDER BY created_at DESC
    `);

    officers.forEach((officer, index) => {
      console.log(`\n   Officer #${index + 1}:`);
      console.log(`   - ID: ${officer.id}`);
      console.log(`   - Name: ${officer.name}`);
      console.log(`   - Position: ${officer.position}`);
      console.log(`   - Organization: ${officer.organization_assigned}`);
      console.log(`   - Image: ${officer.image_path || 'None'}`);
      console.log(`   - Created: ${officer.created_at}`);
    });

    // Test the query that the API uses
    console.log('\n5. Testing API query:');
    const [apiResult] = await connection.execute(
      'SELECT id, name, position, description, organization_assigned AS section, image_path AS profile_image, created_at, updated_at FROM organization_officers ORDER BY created_at DESC'
    );
    console.log(`   API would return ${apiResult.length} officers`);
    console.log('   Sample response:', JSON.stringify(apiResult[0], null, 2));

    console.log('\n=== End Debug Report ===\n');
    
    connection.release();
    await pool.end();
  } catch (err) {
    console.error('\n✗ Error:', err.message, '\n');
    process.exit(1);
  }
}

debugOfficers().catch(err => {
  console.error('Fatal error:', err);
  process.exit(1);
});
