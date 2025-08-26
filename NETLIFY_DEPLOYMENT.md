# 🚀 FOLICEA Summit 2025 - Netlify Deployment Guide

## 📋 Overview
This guide will help you deploy your FOLICEA Summit 2025 website to Netlify with serverless backend functions.

## 🔧 Prerequisites
- GitHub account
- Netlify account (free tier available)
- Node.js installed locally

## 📁 Project Structure
```
folicea/
├── client/                 # React frontend
├── netlify/
│   └── functions/         # Netlify Functions (backend)
│       ├── participants.js
│       ├── contact.js
│       └── health.js
├── netlify.toml           # Netlify configuration
└── package.json
```

## 🚀 Deployment Steps

### Step 1: Push to GitHub
1. Create a new repository on GitHub
2. Push your code to GitHub:
```bash
git init
git add .
git commit -m "Initial commit - FOLICEA Summit 2025"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/folicea-summit-2025.git
git push -u origin main
```

### Step 2: Connect to Netlify
1. Go to [Netlify Dashboard](https://app.netlify.com/teams/wesley-24/projects)
2. Click "Add new site" → "Import an existing project"
3. Connect your GitHub account
4. Select your `folicea-summit-2025` repository

### Step 3: Configure Build Settings
Netlify will automatically detect the settings from `netlify.toml`:
- **Build command**: `npm run build`
- **Publish directory**: `client/build`
- **Functions directory**: `netlify/functions`

### Step 4: Set Environment Variables (Optional)
In Netlify Dashboard → Site settings → Environment variables:
```
NODE_ENV=production
MONGODB_URI=your_mongodb_connection_string (if using database)
EMAIL_SERVICE_API_KEY=your_email_service_key (if using email service)
```

### Step 5: Deploy
1. Click "Deploy site"
2. Wait for the build to complete
3. Your site will be live at: `https://your-site-name.netlify.app`

## 🔗 API Endpoints

### Health Check
- **URL**: `https://your-site.netlify.app/.netlify/functions/health`
- **Method**: GET
- **Response**: API status and information

### Participant Registration
- **URL**: `https://your-site.netlify.app/.netlify/functions/participants`
- **Method**: POST
- **Body**: JSON with registration data
- **Response**: Registration confirmation

### Contact Form
- **URL**: `https://your-site.netlify.app/.netlify/functions/contact`
- **Method**: POST
- **Body**: JSON with contact form data
- **Response**: Contact form confirmation

## 🔄 Frontend API Integration

### Update API Base URL
In your React components, update API calls to use Netlify Functions:

```javascript
// Before (local development)
const response = await fetch('/api/participants/register', {
    method: 'POST',
    body: formData
});

// After (Netlify deployment)
const response = await fetch('/.netlify/functions/participants', {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json'
    },
    body: JSON.stringify(formData)
});
```

### Environment-based API URLs
Create a configuration file `client/src/config/api.js`:

```javascript
const API_BASE = process.env.NODE_ENV === 'production' 
    ? '/.netlify/functions' 
    : '/api';

export const API_ENDPOINTS = {
    participants: `${API_BASE}/participants`,
    contact: `${API_BASE}/contact`,
    health: `${API_BASE}/health`
};
```

## 🛠️ Local Development

### Install Netlify CLI
```bash
npm install -g netlify-cli
```

### Run Locally with Netlify Functions
```bash
# Install dependencies
npm install
cd client && npm install
cd ..

# Start development server
netlify dev
```

This will run both the React frontend and Netlify Functions locally.

## 📧 Email Integration (Optional)

To add email functionality to your Netlify Functions:

1. **Install email service** (e.g., SendGrid, Mailgun):
```bash
npm install @sendgrid/mail
```

2. **Update functions** to send emails:
```javascript
// In participants.js or contact.js
const sgMail = require('@sendgrid/mail');
sgMail.setApiKey(process.env.SENDGRID_API_KEY);

// Send email
await sgMail.send({
    to: 'recipient@example.com',
    from: 'noreply@folicea.org',
    subject: 'Registration Confirmation',
    text: 'Thank you for registering!'
});
```

3. **Add environment variable** in Netlify:
```
SENDGRID_API_KEY=your_sendgrid_api_key
```

## 🔒 Security Considerations

1. **CORS**: Functions are configured with CORS headers
2. **Validation**: All inputs are validated using express-validator
3. **Rate Limiting**: Consider adding rate limiting for production
4. **Environment Variables**: Keep sensitive data in environment variables

## 📊 Monitoring

- **Function Logs**: View in Netlify Dashboard → Functions
- **Site Analytics**: Available in Netlify Dashboard
- **Performance**: Netlify provides built-in performance monitoring

## 🆘 Troubleshooting

### Common Issues:
1. **Build Failures**: Check build logs in Netlify Dashboard
2. **Function Errors**: Check function logs and environment variables
3. **CORS Issues**: Ensure CORS headers are properly set
4. **API Timeouts**: Functions have a 10-second timeout limit

### Debug Commands:
```bash
# Test functions locally
netlify functions:invoke participants

# View function logs
netlify functions:logs

# Check build status
netlify status
```

## 🎉 Success!
Your FOLICEA Summit 2025 website is now deployed with:
- ✅ React frontend hosted on Netlify
- ✅ Serverless backend functions
- ✅ Form handling and validation
- ✅ Scalable and cost-effective hosting

## 📞 Support
For issues with:
- **Netlify**: Check [Netlify Documentation](https://docs.netlify.com/)
- **Functions**: Check [Netlify Functions Docs](https://docs.netlify.com/functions/overview/)
- **Project**: Contact the development team
