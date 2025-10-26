# 🚀 Supabase Edge Function Deployment Script (PowerShell)
# This script deploys the analyze-document function to Supabase

Write-Host "🚀 Deploying Supabase Edge Function..." -ForegroundColor Green

# Check if Supabase CLI is available
try {
    $supabaseVersion = npx supabase --version 2>$null
    Write-Host "✅ Supabase CLI found: $supabaseVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Supabase CLI not found. Installing..." -ForegroundColor Red
    npm install -g supabase
}

# Check if user is logged in
Write-Host "🔐 Checking Supabase authentication..." -ForegroundColor Yellow
try {
    npx supabase projects list 2>$null | Out-Null
    Write-Host "✅ Authenticated with Supabase" -ForegroundColor Green
} catch {
    Write-Host "❌ Not logged in to Supabase. Please run: npx supabase login" -ForegroundColor Red
    Write-Host "This will open a browser window for authentication." -ForegroundColor Yellow
    exit 1
}

# Deploy the function
Write-Host "📦 Deploying analyze-document function..." -ForegroundColor Yellow
try {
    npx supabase functions deploy analyze-document --project-ref bujwubwpknbuqjssuwrx
    
    Write-Host "✅ Function deployed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "🔧 Next steps:" -ForegroundColor Cyan
    Write-Host "1. Go to https://supabase.com/dashboard/project/bujwubwpknbuqjssuwrx" -ForegroundColor White
    Write-Host "2. Navigate to Settings → Edge Functions" -ForegroundColor White
    Write-Host "3. Add environment variables:" -ForegroundColor White
    Write-Host "   - LOVABLE_API_KEY" -ForegroundColor Gray
    Write-Host "   - SUPABASE_URL" -ForegroundColor Gray
    Write-Host "   - SUPABASE_SERVICE_ROLE_KEY" -ForegroundColor Gray
    Write-Host ""
    Write-Host "🧪 Test the function:" -ForegroundColor Cyan
    Write-Host "curl -X POST https://bujwubwpknbuqjssuwrx.supabase.co/functions/v1/analyze-document \" -ForegroundColor White
    Write-Host "  -H \"Authorization: Bearer YOUR_ANON_KEY\" \" -ForegroundColor White
    Write-Host "  -H \"Content-Type: application/json\" \" -ForegroundColor White
    Write-Host "  -d '{\"documentId\": \"test\", \"content\": \"test content\"}'" -ForegroundColor White
    
} catch {
    Write-Host "❌ Deployment failed. Check the error messages above." -ForegroundColor Red
    Write-Host "Common issues:" -ForegroundColor Yellow
    Write-Host "- Make sure you're logged in: npx supabase login" -ForegroundColor Gray
    Write-Host "- Check your project ID is correct" -ForegroundColor Gray
    Write-Host "- Ensure you have deployment permissions" -ForegroundColor Gray
    exit 1
}
