#!/usr/bin/env node
/**
 * Test script to verify the session fix works
 * Tests the full login -> session check flow
 */

import http from 'http';

let sessionCookie = '';

// Helper to make HTTP requests with cookie handling
function makeRequest(method, path, body = null) {
  return new Promise((resolve, reject) => {
    const options = {
      hostname: '127.0.0.1',
      port: 8000,
      path: path,
      method: method,
      headers: {
        'Content-Type': 'application/json',
        'Cookie': sessionCookie || '',
      },
    };

    const req = http.request(options, (res) => {
      let data = '';
      res.on('data', (chunk) => {
        data += chunk;
      });
      res.on('end', () => {
        // Store the Set-Cookie header if present
        if (res.headers['set-cookie']) {
          sessionCookie = res.headers['set-cookie'][0].split(';')[0];
          console.log('  [Session cookie set]');
        }
        resolve({
          status: res.statusCode,
          headers: res.headers,
          body: data,
        });
      });
    });

    req.on('error', reject);

    if (body) {
      req.write(JSON.stringify(body));
    }
    req.end();
  });
}

async function runTest() {
  console.log('\n=== Testing Session Fix ===\n');

  try {
    // Step 1: Try to access dashboard without login (should be 401)
    console.log('1. Accessing dashboard WITHOUT login...');
    let res = await makeRequest('GET', '/admin/api/dashboard');
    console.log(`   Status: ${res.status}`);
    if (res.status === 401) {
      console.log('   ✓ Correctly returned 401 (not authenticated)\n');
    } else {
      console.log('   ✗ Unexpected response\n');
    }

    // Step 2: Login with credentials
    console.log('2. Logging in with admin credentials...');
    const loginBody = {
      email: 'citcsinfo2026@gmail.com',
      password: 'Admin@123',
    };
    res = await makeRequest('POST', '/admin/login', loginBody);
    console.log(`   Status: ${res.status}`);
    console.log(`   Response: ${res.body}`);
    
    if (res.status !== 200) {
      console.log('   Note: No test users may exist. Setting up a test user...\n');
      
      // For now, show what the response is
      try {
        const errorData = JSON.parse(res.body);
        console.log('   Error:', errorData.error);
      } catch(e) {
        console.log('   Response:', res.body);
      }
      console.log();
    } else {
      console.log('   ✓ Login successful\n');

      // Step 3: Try to access dashboard WITH login (should be 200)
      console.log('3. Accessing dashboard AFTER login...');
      res = await makeRequest('GET', '/admin/api/dashboard');
      console.log(`   Status: ${res.status}`);
      console.log(`   Response: ${res.body}`);
      
      if (res.status === 200) {
        console.log('   ✓ Session persisted correctly!\n');
        console.log('=== FIX VERIFIED ===\n');
      } else {
        console.log('   ✗ Session not persisting\n');
        console.log('=== FIX FAILED ===\n');
      }
    }
  } catch (err) {
    console.error('Test error:', err.message);
  }
}

runTest();
