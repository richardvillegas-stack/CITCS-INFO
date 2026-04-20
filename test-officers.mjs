import './src/vite-env.d.ts';
import { execSync } from 'child_process';

// Simple test to check backend officers endpoint
const backendUrl = 'http://127.0.0.1:8000/admin/api/organizations';

async function testOfficersAPI() {
  console.log('\n=== Testing Officers API ===\n');
  console.log('Endpoint:', backendUrl);
  
  try {
    // This requires authentication, so let's test with a different approach
    console.log('Testing database connection...');
    
    // Import the backend db-service to test directly
    const dbService = await import('./backend/db-service.js');
    
    const result = await dbService.default.getOfficers();
    
    console.log('\nDatabase Query Result:');
    console.log('- Success:', result.success);
    console.log('- Officer Count:', result.data?.length || 0);
    
    if (result.data && result.data.length > 0) {
      console.log('\nFirst Officer:');
      console.log(JSON.stringify(result.data[0], null, 2));
    } else {
      console.log('\n⚠ No officers found in database');
      console.log('   Please add officers through the admin panel');
    }
    
  } catch (err) {
    console.error('Error:', err.message);
  }
}

testOfficersAPI();
