# 🚀 Deploy Supabase Edge Function

## The CORS Error Explained

The error you're seeing:
```
Access to fetch at 'https://bujwubwpknbuqjssuwrx.supabase.co/functions/v1/analyze-document' from origin 'http://localhost:5174' has been blocked by CORS policy: Response to preflight request doesn't pass access control check: It does not have HTTP ok status.
```

**Root Cause**: The Supabase Edge Function `analyze-document` is not deployed yet. The function exists in your local code but hasn't been deployed to Supabase, so the endpoint returns a 404/error, causing the CORS preflight request to fail.

## ✅ Solution: Deploy the Function

### Step 1: Install Supabase CLI (if not already installed)
```bash
npm install -g supabase
```

### Step 2: Login to Supabase
```bash
npx supabase login
```
This will open a browser window for authentication.

### Step 3: Deploy the Function
```bash
npx supabase functions deploy analyze-document --project-ref ysznjrebtwsiyllriydb
```

### Step 4: Set Environment Variables
The function needs these environment variables in your Supabase project:

1. Go to your Supabase Dashboard: https://supabase.com/dashboard/project/ysznjrebtwsiyllriydb
2. Navigate to Settings → Edge Functions
3. Add these environment variables:
   - `LOVABLE_API_KEY`: Your Lovable API key
   - `SUPABASE_URL`: Your Supabase URL
   - `SUPABASE_SERVICE_ROLE_KEY`: Your service role key

### Step 5: Test the Function
After deployment, test it:
```bash
curl -X POST https://bujwubwpknbuqjssuwrx.supabase.co/functions/v1/analyze-document \
  -H "Authorization: Bearer YOUR_ANON_KEY" \
  -H "Content-Type: application/json" \
  -d '{"documentId": "test", "content": "test content"}'
```

## 🔧 Alternative: Quick Test Without Deployment

If you want to test the upload functionality without deploying the function yet, you can temporarily modify the code to skip the analysis step:

1. The function will now show a helpful error message instead of crashing
2. Document upload will still work (file gets saved to Supabase)
3. Analysis will be skipped until the function is deployed

## ✅ What's Fixed

1. **Better Error Messages**: The app now shows clear error messages when the function isn't deployed
2. **CORS Headers**: The function has proper CORS headers for when it's deployed
3. **Graceful Degradation**: The app doesn't crash when the function is unavailable

## 🎯 Next Steps

1. Deploy the function using the steps above
2. Set the required environment variables
3. Test the upload functionality
4. The CORS error will be resolved once the function is properly deployed

The function code is already fixed with proper CORS headers - it just needs to be deployed to Supabase!
