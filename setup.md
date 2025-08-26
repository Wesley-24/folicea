# FOLICEA Summit 2025 - Setup Guide

## 🚀 Quick Start

### 1. Install Dependencies
```bash
npm run install-all
```

### 2. Create Environment File
Create a `.env` file in the root directory:
```env
# Server Configuration
PORT=5000
NODE_ENV=development

# Database Configuration
MONGODB_URI=mongodb://localhost:27017/folicea-summit

# Email Configuration (Gmail)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key-here
JWT_EXPIRES_IN=7d

# Admin Credentials
ADMIN_USERNAME=admin
ADMIN_PASSWORD=folicea2025
```

### 3. Create Uploads Directory
```bash
mkdir uploads
```

### 4. Start the Application
```bash
# Development mode (both frontend and backend)
npm run dev

# Or start separately:
npm run server    # Backend only
npm run client    # Frontend only
```

## 🌐 Access Points
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **Admin Panel**: http://localhost:3000/admin

## 📧 Email Setup (Gmail)
1. Enable 2-factor authentication on your Gmail account
2. Generate an App Password
3. Use the App Password in your `.env` file

## 🗄️ Database Setup
1. Install MongoDB locally or use MongoDB Atlas
2. Create a database named `folicea-summit`
3. Update the `MONGODB_URI` in your `.env` file

## 🔑 Admin Access
- **Username**: admin
- **Password**: folicea2025
- Change these in production!

## 📱 Features Implemented

### ✅ Frontend
- Modern React application with responsive design
- Liberian-themed styling (Red, White, Blue)
- Interactive components with smooth animations
- Mobile-first responsive design
- Countdown timer to summit date
- Comprehensive registration form

### ✅ Backend
- Node.js/Express server with RESTful API
- MongoDB database integration
- Automatic email notifications
- File upload handling for profile photos
- Admin panel for management
- Data export functionality (CSV)

### ✅ Key Functionalities
- Participant registration with comprehensive form
- Contact form for general inquiries
- Automatic email confirmation with payment instructions
- Admin dashboard for event management
- Real-time statistics and reporting

## 🎨 Design Features
- **Liberian Flag Colors**: Red (#dc2626), White (#ffffff), Blue (#1e40af)
- **Modern UI/UX** with smooth animations
- **Responsive Design** for all devices
- **Professional Typography** using Inter font
- **Interactive Elements** with hover effects

## 📧 Email Templates
- **Registration Confirmation** - Welcome message with payment instructions
- **Contact Confirmation** - Acknowledgment of contact form submission
- **Payment Reminders** - Follow-up emails for pending payments

## 🔒 Security Features
- Input validation on all forms
- File upload security with size and type restrictions
- CORS protection for API endpoints
- Helmet.js for security headers
- Rate limiting to prevent abuse

## 🚀 Next Steps
1. Customize content for your specific needs
2. Add more pages (About, Program, Speakers, etc.)
3. Configure production environment variables
4. Set up hosting and domain
5. Test all functionality thoroughly

## 📞 Support
For questions or support:
- Email: info@folicea.org
- Phone: +256 123 456 789

---

**FOLICEA Summit 2025** - Uniting Liberian Communities Across East Africa for Progress and Collaboration 🇱🇷
