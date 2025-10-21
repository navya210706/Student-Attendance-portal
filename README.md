# Enhanced Attendance Portal

A comprehensive web-based attendance management system built with Java Servlets, JSP, and MySQL. This system provides a complete solution for tracking student attendance with advanced features like profile management, attendance analytics, and admin tracking capabilities.

## 🚀 Features

### 👨‍🎓 Student Features
- **Student Registration**: Complete profile setup with photo upload
- **Unified Login**: Single login page for both students and admins
- **Attendance Marking**: Use attendance codes to mark presence
- **Dashboard**: View personal attendance statistics and charts
- **Profile Management**: Upload and manage profile pictures
- **Monthly Analytics**: Track attendance patterns over time

### 👨‍💼 Admin Features
- **Admin Dashboard**: Comprehensive management interface
- **Code Generation**: Create attendance codes with optional expiry
- **Attendance Tracking**: Monitor all student attendance patterns
- **Student Search**: Find students by roll number, name, or department
- **Individual Tracking**: Detailed attendance history for specific students
- **Analytics**: Overall attendance statistics and trends

### 🔒 Security Features
- **Password Hashing**: BCrypt encryption for all passwords
- **Input Validation**: Comprehensive server-side validation
- **Session Management**: Secure session handling
- **CSRF Protection**: Cross-site request forgery prevention
- **Registration Control**: Only registered students can mark attendance

## 🛠️ Technology Stack

- **Backend**: Java Servlets, JSP
- **Database**: MySQL
- **Build Tool**: Maven
- **Server**: Apache Tomcat (via XAMPP)
- **Frontend**: HTML, CSS, JavaScript
- **Security**: BCrypt password hashing
- **Charts**: Chart.js for analytics

## 📋 Prerequisites

- Java 8 or higher
- XAMPP (Apache + MySQL + Tomcat)
- Maven 3.6+
- Git

## 🚀 Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/attendance-portal.git
cd attendance-portal
```

### 2. Database Setup
1. Start XAMPP services (Apache, MySQL)
2. Open phpMyAdmin: `http://localhost/phpmyadmin`
3. Create database: `attendance_portal`
4. Import the database schema:
   ```sql
   -- Run the complete_database_schema.sql file
   ```

### 3. Configure Database Connection
Update `src/main/resources/database.properties`:
```properties
db.url=jdbc:mysql://localhost:3306/attendance_portal?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
db.username=root
db.password=your_mysql_password
db.driver=com.mysql.cj.jdbc.Driver
```

### 4. Build and Deploy
```bash
# Build the project
mvn clean package

# Deploy to Tomcat
copy target\AttendancePortal-1.0-SNAPSHOT.war C:\xampp\tomcat\webapps\
```

### 5. Access the Application
- **Main Page**: `http://localhost:8080/AttendancePortal-1.0-SNAPSHOT/`
- **Admin Login**: username=`admin`, password=`admin123`
- **Sample Students**: roll=`STU001/STU002/STU003`, password=`student123`

## 📊 Database Schema

### Core Tables
- **`admin`**: Admin user credentials
- **`student`**: Student profiles with photos
- **`student_registration`**: Active student tracking
- **`attendance_session`**: Generated attendance codes
- **`attendance_record`**: Individual attendance records
- **`attendance_statistics`**: Monthly attendance analytics

### Relationships
```
admin → attendance_session → attendance_record → student
                                    ↓
                            student_registration
                                    ↓
                            attendance_statistics
```

## 🎯 Usage Guide

### For Students
1. **Registration**: Complete profile setup with photo
2. **Login**: Use roll number and password
3. **Mark Attendance**: Enter attendance codes
4. **View Dashboard**: Check attendance statistics and charts

### For Admins
1. **Login**: Use admin credentials
2. **Generate Codes**: Create attendance codes
3. **Track Attendance**: Monitor all student attendance
4. **Search Students**: Find specific students by various criteria
5. **View Analytics**: Analyze attendance patterns

## 📱 Screenshots

### Main Features
- **Unified Login Page**: Single interface for students and admins
- **Student Dashboard**: Personal attendance analytics
- **Admin Tracking**: Comprehensive attendance monitoring
- **Student Search**: Find students by roll, name, or department
- **Attendance Analytics**: Visual charts and statistics

## 🔧 Configuration

### Database Configuration
The application uses externalized database configuration in `database.properties`:
```properties
# Database Configuration
db.url=jdbc:mysql://localhost:3306/attendance_portal
db.username=root
db.password=
db.driver=com.mysql.cj.jdbc.Driver
```

### File Upload Configuration
- **Profile Pictures**: Stored in `src/main/webapp/uploads/`
- **Default Avatar**: `src/main/webapp/assets/default-avatar.png`
- **Supported Formats**: JPG, PNG, GIF

## 🚀 Deployment

### Development
```bash
mvn clean package
# Deploy to local Tomcat
```

### Production
1. Update database configuration
2. Set up proper file permissions
3. Configure HTTPS
4. Set up database backups
5. Monitor application logs

## 📈 Features Overview

### Student Management
- ✅ Complete profile registration
- ✅ Photo upload functionality
- ✅ Department and year tracking
- ✅ Contact information management

### Attendance System
- ✅ Code-based attendance marking
- ✅ Session management with expiry
- ✅ Duplicate prevention
- ✅ Real-time attendance tracking

### Analytics & Reporting
- ✅ Monthly attendance statistics
- ✅ Individual student tracking
- ✅ Department-wise analytics
- ✅ Performance indicators

### Admin Tools
- ✅ Comprehensive dashboard
- ✅ Student search and filtering
- ✅ Attendance pattern analysis
- ✅ Session management

## 🔒 Security Considerations

- **Password Security**: BCrypt hashing for all passwords
- **Input Validation**: Server-side validation for all inputs
- **Session Security**: Proper session management
- **File Upload Security**: Restricted file types and sizes
- **SQL Injection Prevention**: Prepared statements throughout

## 🐛 Troubleshooting

### Common Issues
1. **Database Connection Failed**: Check MySQL service and credentials
2. **File Upload Issues**: Verify uploads directory permissions
3. **Session Problems**: Clear browser cache and cookies
4. **Build Errors**: Check Java version compatibility

### Logs
- Application logs are written to server logging system
- Check for database connection issues
- Monitor authentication failures
- Track file upload errors

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Commit changes: `git commit -am 'Add feature'`
4. Push to branch: `git push origin feature-name`
5. Submit a pull request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **Your Name** - *Initial work* - [YourGitHub](https://github.com/yourusername)

## 🙏 Acknowledgments

- Java Servlet API
- MySQL Database
- XAMPP Development Environment
- Chart.js for analytics
- BCrypt for password security

## 📞 Support

For support and questions:
- Create an issue in the repository
- Check the troubleshooting section
- Review the database setup guide

## 🔄 Version History

- **v1.0.0** - Initial release with basic attendance tracking
- **v1.1.0** - Added student registration and profile management
- **v1.2.0** - Implemented unified login system
- **v1.3.0** - Added comprehensive admin tracking features
- **v1.4.0** - Enhanced with student search and analytics

---

**Note**: This is a development project. For production use, ensure proper security configurations, database backups, and monitoring systems are in place.