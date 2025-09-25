# 🚀 Supabase Setup Guide

## Quick Setup Steps

### 1. Create Supabase Project

1. Go to [supabase.com](https://supabase.com)
2. Sign up/Login to your account
3. Click "New Project"
4. Choose your organization
5. Enter project details:
   - **Name**: `fitness-app` (or your preferred name)
   - **Database Password**: Create a strong password (save this!)
   - **Region**: Choose closest to your users
6. Click "Create new project"
7. Wait for the project to be provisioned (2-3 minutes)

### 2. Get Your Credentials

1. Go to **Settings** → **API** in your Supabase dashboard
2. Copy the following values:
   - **Project URL** (starts with `https://`)
   - **anon/public key** (long JWT token)

### 3. Update Configuration

Open `lib/core/constants/supabase_config.dart` and replace:

```dart
static const String supabaseUrl = 'YOUR_ACTUAL_SUPABASE_URL_HERE';
static const String supabaseAnonKey = 'YOUR_ACTUAL_ANON_KEY_HERE';
```

### 4. Setup Database Schema

1. Go to **SQL Editor** in your Supabase dashboard
2. Copy the entire contents of `supabase_schema.sql`
3. Paste it into the SQL Editor
4. Click **Run** to execute the schema

### 5. Configure Authentication

1. Go to **Authentication** → **Providers**
2. Ensure **Email** provider is enabled
3. (Optional) Configure email templates in **Auth** → **Templates**

### 6. Test the Setup

Run the app:
```bash
flutter run
```

You should see:
- ✅ "🚀 Connected to Supabase production" in console
- ✅ App loads without errors
- ✅ Can navigate to login screen

## 🔧 Local Development (Optional)

If you want to use Supabase CLI for local development:

1. Install Supabase CLI:
   ```bash
   npm install -g supabase
   ```

2. Initialize local project:
   ```bash
   supabase init
   ```

3. Start local Supabase:
   ```bash
   supabase start
   ```

4. The app will automatically use local credentials when `supabaseUrl` is set to `'YOUR_SUPABASE_URL'`

## 🚨 Troubleshooting

### Common Issues

**"Failed to initialize Supabase"**
- ✅ Check your URL and key are correct
- ✅ Ensure your Supabase project is active
- ✅ Verify you copied the full URL and key

**"Authentication not working"**
- ✅ Check email provider is enabled
- ✅ Verify database schema was executed
- ✅ Check RLS policies are active

**"Database connection failed"**
- ✅ Ensure your project is not paused
- ✅ Check your database password is correct
- ✅ Verify the schema was executed properly

### Getting Help

1. Check Supabase dashboard for any error messages
2. Review the console output for specific error details
3. Ensure all steps were completed correctly
4. Check that your project is not paused or deleted

## ✅ Verification Checklist

- [ ] Supabase project created
- [ ] Credentials copied to `supabase_config.dart`
- [ ] Database schema executed
- [ ] Email authentication enabled
- [ ] App runs without errors
- [ ] Can access login screen
- [ ] Console shows "Connected to Supabase production"

---

**🎉 Once complete, you'll have a fully functional fitness app with authentication!**
