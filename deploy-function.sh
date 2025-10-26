#!/bin/bash

# 🚀 Supabase Edge Function Deployment Script
# This script deploys the analyze-document function to Supabase

echo "🚀 Deploying Supabase Edge Function..."

# Check if Supabase CLI is installed
if ! command -v supabase &> /dev/null; then
    echo "❌ Supabase CLI not found. Installing..."
    npm install -g supabase
fi

# Check if user is logged in
echo "🔐 Checking Supabase authentication..."
if ! npx supabase projects list &> /dev/null; then
    echo "❌ Not logged in to Supabase. Please run: npx supabase login"
    exit 1
fi

# Deploy the function
echo "📦 Deploying analyze-document function..."
npx supabase functions deploy analyze-document --project-ref bujwubwpknbuqjssuwrx

if [ $? -eq 0 ]; then
    echo "✅ Function deployed successfully!"
    echo ""
    echo "🔧 Next steps:"
    echo "1. Go to https://supabase.com/dashboard/project/bujwubwpknbuqjssuwrx"
    echo "2. Navigate to Settings → Edge Functions"
    echo "3. Add environment variables:"
    echo "   - LOVABLE_API_KEY"
    echo "   - SUPABASE_URL"
    echo "   - SUPABASE_SERVICE_ROLE_KEY"
    echo ""
    echo "🧪 Test the function:"
    echo "curl -X POST https://bujwubwpknbuqjssuwrx.supabase.co/functions/v1/analyze-document \\"
    echo "  -H \"Authorization: Bearer YOUR_ANON_KEY\" \\"
    echo "  -H \"Content-Type: application/json\" \\"
    echo "  -d '{\"documentId\": \"test\", \"content\": \"test content\"}'"
else
    echo "❌ Deployment failed. Check the error messages above."
    exit 1
fi
