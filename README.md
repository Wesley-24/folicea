# FOLICEA Summit 2025 - Web Application

A modern, responsive web application for the Federation of Liberian Communities in East Africa (FOLICEA) Summit 2025.

## 🌟 Features

### Frontend
- **Modern React Application** with responsive design
- **Liberian-themed styling** (Red, White, Blue colors)
- **Interactive components** with smooth animations
- **Mobile-first responsive design**
- **Countdown timer** to summit date
- **Comprehensive registration form** for participants

### Backend
- **Node.js/Express server** with RESTful API
- **MongoDB database** for data persistence
- **Automatic email notifications** for registrations
- **File upload handling** for profile photos
- **Admin panel** for managing participants and contacts
- **Data export** functionality (CSV)

### Key Functionalities
- **Participant Registration** with comprehensive form
- **Contact Form** for general inquiries
- **Automatic Email Confirmation** with payment instructions
- **Admin Dashboard** for event management
- **Real-time Statistics** and reporting

## 🚀 Quick Start

### Prerequisites
- Node.js (v16 or higher)
- MongoDB (local or cloud instance)
- Gmail account for email functionality

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd folicea-summit-2025
   ```

2. **Install dependencies**
   ```bash
   npm run install-all
   ```

3. **Environment Configuration**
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
   
   # File Upload Configuration
   MAX_FILE_SIZE=5242880
   UPLOAD_PATH=uploads/
   ```

4. **Start the application**
   ```bash
   # Development mode (both frontend and backend)
   npm run dev
   
   # Or start separately:
   npm run server    # Backend only
   npm run client    # Frontend only
   ```

5. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000
   - Admin Panel: http://localhost:3000/admin

## 📁 Project Structure

```
folicea-summit-2025/
├── client/                 # React frontend
│   ├── src/
│   │   ├── components/     # Reusable components
│   │   ├── pages/         # Page components
│   │   ├── App.js         # Main app component
│   │   └── index.js       # Entry point
│   └── package.json
├── server/                 # Node.js backend
│   ├── models/            # Database models
│   ├── routes/            # API routes
│   ├── services/          # Business logic
│   └── index.js           # Server entry point
├── uploads/               # File uploads directory
├── package.json           # Root package.json
└── README.md
```

## 🔧 Configuration

### Email Setup (Gmail)
1. Enable 2-factor authentication on your Gmail account
2. Generate an App Password
3. Use the App Password in your `.env` file

### Database Setup
1. Install MongoDB locally or use MongoDB Atlas
2. Create a database named `folicea-summit`
3. Update the `MONGODB_URI` in your `.env` file

### File Uploads
1. Create an `uploads/` directory in the root
2. Ensure the directory has write permissions
3. The server will automatically handle file uploads

## 📱 Pages & Features

### Public Pages
- **Home** - Landing page with countdown and key information
- **About** - Information about FOLICEA and the summit
- **Program** - Detailed summit schedule and agenda
- **Speakers** - Featured speakers and special guests
- **Registration** - Participant registration form
- **News** - Latest updates and announcements
- **Contact** - Contact form and information
- **FAQs** - Frequently asked questions

### Admin Features
- **Dashboard** - Overview of registrations and statistics
- **Participant Management** - View, edit, and manage registrations
- **Contact Management** - Handle contact form submissions
- **Data Export** - Export participant data to CSV
- **Email Management** - Send bulk emails and reminders

## 🎨 Design Features

- **Liberian Flag Colors**: Red (#dc2626), White (#ffffff), Blue (#1e40af)
- **Modern UI/UX** with smooth animations
- **Responsive Design** for all devices
- **Accessibility** features and best practices
- **Professional Typography** using Inter font
- **Interactive Elements** with hover effects

## 📧 Email Templates

The application includes professionally designed email templates for:
- **Registration Confirmation** - Welcome message with payment instructions
- **Contact Confirmation** - Acknowledgment of contact form submission
- **Payment Reminders** - Follow-up emails for pending payments
- **Event Updates** - Important summit information and changes

## 🔒 Security Features

- **Input Validation** on all forms
- **File Upload Security** with size and type restrictions
- **CORS Protection** for API endpoints
- **Helmet.js** for security headers
- **Rate Limiting** to prevent abuse
- **Data Sanitization** for database operations

## 📊 Data Management

### Participant Data
- Personal information and contact details
- Professional background and experience
- Travel and accommodation preferences
- Dietary requirements and T-shirt preferences
- Profile photo uploads
- Registration and payment status

### Contact Messages
- General inquiries and questions
- Sponsorship requests
- Speaker proposals
- Technical support requests
- Message status tracking

## 🚀 Deployment

### Production Build
```bash
npm run build
```

### Environment Variables for Production
- Set `NODE_ENV=production`
- Use production MongoDB URI
- Configure production email settings
- Set secure JWT secret
- Configure CORS for production domain

### Recommended Hosting
- **Frontend**: Vercel, Netlify, or AWS S3
- **Backend**: Heroku, DigitalOcean, or AWS EC2
- **Database**: MongoDB Atlas
- **File Storage**: AWS S3 or similar cloud storage

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 📞 Support

For support or questions about the FOLICEA Summit 2025:
- Email: info@folicea.org
- Phone: +256 123 456 789
- Website: https://folicea.org

## 🙏 Acknowledgments

- FOLICEA organizing committee
- Liberian community in East Africa
- All participants and supporters
- Open source community contributors

---

**FOLICEA Summit 2025** - Uniting Liberian Communities Across East Africa for Progress and Collaboration 🇱🇷
