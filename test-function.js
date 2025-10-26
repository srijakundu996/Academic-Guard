// 🧪 Test script for the deployed Supabase Edge Function
// Run this after deploying the function to verify it works

const SUPABASE_URL = 'https://bujwubwpknbuqjssuwrx.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlzem5qcmVidHdzaXlsbHJpeWRiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk5MDA3MTUsImV4cCI6MjA3NTQ3NjcxNX0.EVVigGL3ICnifPsp6NtfG7It6PB6YSlU35HPVchAYrM';

async function testFunction() {
  console.log('🧪 Testing Supabase Edge Function...');
  
  try {
    const response = await fetch(`${SUPABASE_URL}/functions/v1/analyze-document`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${SUPABASE_ANON_KEY}`,
      },
      body: JSON.stringify({
        documentId: 'test-doc-123',
        content: 'This is a test document for analysis. It contains some sample text to verify the function works correctly.',
        metadata: {
          fileName: 'test.txt',
          fileType: 'text/plain'
        }
      }),
    });

    console.log('📊 Response status:', response.status);
    console.log('📊 Response headers:', Object.fromEntries(response.headers.entries()));

    if (response.ok) {
      const data = await response.json();
      console.log('✅ Function test successful!');
      console.log('📄 Response data:', JSON.stringify(data, null, 2));
    } else {
      const errorText = await response.text();
      console.log('❌ Function test failed:');
      console.log('📄 Error response:', errorText);
    }
  } catch (error) {
    console.log('❌ Network error:', error.message);
    console.log('💡 This might mean the function is not deployed yet.');
  }
}

// Test OPTIONS preflight request
async function testCORS() {
  console.log('\n🔍 Testing CORS preflight request...');
  
  try {
    const response = await fetch(`${SUPABASE_URL}/functions/v1/analyze-document`, {
      method: 'OPTIONS',
      headers: {
        'Access-Control-Request-Method': 'POST',
        'Access-Control-Request-Headers': 'authorization, content-type',
      },
    });

    console.log('📊 OPTIONS response status:', response.status);
    console.log('📊 CORS headers:');
    console.log('  - Access-Control-Allow-Origin:', response.headers.get('Access-Control-Allow-Origin'));
    console.log('  - Access-Control-Allow-Methods:', response.headers.get('Access-Control-Allow-Methods'));
    console.log('  - Access-Control-Allow-Headers:', response.headers.get('Access-Control-Allow-Headers'));
    
    if (response.ok) {
      console.log('✅ CORS preflight test successful!');
    } else {
      console.log('❌ CORS preflight test failed');
    }
  } catch (error) {
    console.log('❌ CORS test error:', error.message);
  }
}

// Run tests
async function runTests() {
  await testCORS();
  await testFunction();
}

runTests();
