# Setup Guide for Flutter Fitness App

## 🚀 Quick Start

### 1. Supabase Project Setup

1. **Create Supabase Project**
   - Go to [supabase.com](https://supabase.com)
   - Create a new project
   - Choose a region close to your users
   - Wait for the project to be provisioned

2. **Configure Database Schema**
   - Go to the SQL Editor in your Supabase dashboard
   - Copy and paste the contents of `supabase_schema.sql`
   - Execute the SQL to create tables and policies

3. **Get Your Credentials**
   - Go to Settings > API in your Supabase dashboard
   - Copy your Project URL and anon/public key
   - Update `lib/core/constants/supabase_config.dart`:

```dart
class SupabaseConfig {
  static const String supabaseUrl = 'YOUR_ACTUAL_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_ACTUAL_ANON_KEY';
}
```

### 2. Authentication Setup

1. **Enable Email Authentication**
   - Go to Authentication > Providers in Supabase dashboard
   - Enable Email provider
   - Configure email templates if desired

2. **Configure Redirect URLs**
   - Add your app's custom URL scheme to redirect URLs
   - For development: `io.supabase.fitnessapp://login-callback/`

### 3. Development Setup

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Generate Code**
   ```bash
   dart run build_runner build
   ```

3. **Run the App**
   ```bash
   flutter run
   ```

## 🔧 Cursor IDE Configuration

### 1. Supabase MCP Integration

Update `.cursor/mcp.json` with your actual Supabase credentials:

```json
{
  "mcpServers": {
    "supabase": {
      "command": "npx",
      "args": ["-y", "@supabase/mcp-server"],
      "env": {
        "SUPABASE_URL": "YOUR_ACTUAL_SUPABASE_URL",
        "SUPABASE_ANON_KEY": "YOUR_ACTUAL_ANON_KEY"
      }
    }
  }
}
```

### 2. AI-Assisted Development

The `.cursorrules` file provides context for AI code generation. Use prompts like:

- "Create a new workout screen using the established patterns"
- "Add a new exercise entity with proper validation"
- "Implement a workout statistics feature"

## 🧪 Testing the Setup

1. **Run the App**
   ```bash
   flutter run
   ```

2. **Test Authentication**
   - Try signing up with a new email
   - Check your email for verification
   - Sign in with your credentials
   - Test sign out functionality

3. **Verify Database**
   - Check Supabase dashboard > Table Editor
   - Verify tables were created
   - Test RLS policies by creating test data

## 🚨 Troubleshooting

### Common Issues

1. **Build Errors**
   - Run `dart run build_runner build` after adding new models
   - Check that all imports are correct

2. **Supabase Connection Issues**
   - Verify your URL and key are correct
   - Check that RLS policies are properly configured
   - Ensure your Supabase project is active

3. **Authentication Issues**
   - Check email provider is enabled
   - Verify redirect URLs are configured
   - Check email templates if using custom ones

### Getting Help

1. Check the main README.md for architecture details
2. Review the `.cursorrules` file for development patterns
3. Consult Supabase documentation for backend issues
4. Check Flutter documentation for UI/state management issues

## 🎯 Next Steps

Once setup is complete, you can:

1. **Add New Features**
   - Create workout screens
   - Implement workout logging
   - Add progress tracking

2. **Enhance UI**
   - Customize the theme
   - Add animations
   - Improve user experience

3. **Add Testing**
   - Unit tests for business logic
   - Widget tests for UI components
   - Integration tests for full flows

4. **Deploy**
   - Configure for production
   - Set up CI/CD
   - Deploy to app stores

---

**Happy coding! 🚀**
