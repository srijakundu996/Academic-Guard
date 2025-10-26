// 🔍 Check what tables exist in your Supabase database
// Run this to see the current database structure

import { createClient } from '@supabase/supabase-js';

const supabaseUrl = 'https://bujwubwpknbuqjssuwrx.supabase.co';
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlzem5qcmVidHdzaXlsbHJpeWRiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk5MDA3MTUsImV4cCI6MjA3NTQ3NjcxNX0.EVVigGL3ICnifPsp6NtfG7It6PB6YSlU35HPVchAYrM';

const supabase = createClient(supabaseUrl, supabaseKey);

async function checkDatabase() {
  console.log('🔍 Checking Supabase database structure...');
  
  try {
    // Check if analyses table exists
    const { data: analysesData, error: analysesError } = await supabase
      .from('analyses')
      .select('*')
      .limit(1);
    
    if (analysesError) {
      console.log('❌ Analyses table error:', analysesError.message);
    } else {
      console.log('✅ Analyses table exists');
    }
    
    // Check if documents table exists
    const { data: documentsData, error: documentsError } = await supabase
      .from('documents')
      .select('*')
      .limit(1);
    
    if (documentsError) {
      console.log('❌ Documents table error:', documentsError.message);
    } else {
      console.log('✅ Documents table exists');
    }
    
    // List all tables
    const { data: tables, error: tablesError } = await supabase
      .rpc('get_tables');
    
    if (tablesError) {
      console.log('❌ Could not list tables:', tablesError.message);
    } else {
      console.log('📋 Available tables:', tables);
    }
    
  } catch (error) {
    console.error('❌ Database check failed:', error);
  }
}

checkDatabase();
