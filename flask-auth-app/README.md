# Flask Authentication System

A complete JWT-based authentication system built with Flask, MySQL, SQLAlchemy ORM, and bcrypt password hashing with Apache web server integration.

## 🚀 Features

- ✅ **User Registration** with email validation and password strength requirements
- ✅ **User Login** with bcrypt password hashing
- ✅ **JWT Token Authentication** for protected routes
- ✅ **MySQL Database** integration with SQLAlchemy ORM
- ✅ **Object-Relational Mapping (ORM)** using SQLAlchemy for database operations
- ✅ **Apache Web Server** hosting phpMyAdmin for database management
- ✅ **Password Security** with bcrypt hashing
- ✅ **Input Validation** for email format and password strength
- ✅ **Error Handling** with proper HTTP status codes
- ✅ **Database Viewer** script for easy data inspection
- ✅ **Web-based Database Management** via phpMyAdmin on Apache server

## 📁 Project Structure

```
flask-auth-app/
├── .env                    # Environment variables (database config, secrets)
├── requirements.txt        # Python dependencies
├── test_api.sh            # API testing script
├── view_database.py       # Database viewer CLI tool
├── README.md              # This documentation
└── src/
    ├── app.py             # Main Flask application
    ├── config.py          # Configuration settings
    ├── models/
    │   ├── __init__.py    # Models package
    │   └── user.py        # User model with validation
    ├── routes/
    │   ├── __init__.py    # Routes package
    │   ├── auth.py        # Authentication routes
    │   └── main.py        # Main routes
    └── utils/
        ├── __init__.py    # Utils package
        └── jwt_helper.py  # JWT token utilities
```

## 🛠️ Installation & Setup

### Prerequisites

```bash
# Update system packages
sudo apt update

# Install Python and MySQL
sudo apt install python3 python3-pip python3-venv mysql-server

# Install Apache Web Server and phpMyAdmin for web-based database management
sudo apt install apache2 phpmyadmin libapache2-mod-php8.4

# Enable Apache service
sudo systemctl start apache2
sudo systemctl enable apache2
```

### 1. Clone and Setup Project

```bash
# Navigate to project directory
cd /home/dip-roy/Login-and-Registration-System/flask-auth-app

# Create virtual environment
python3 -m venv venv

# Activate virtual environment
source venv/bin/activate

# Install dependencies
pip install --upgrade pip
pip install -r requirements.txt
```

### 2. MySQL Database Setup

```bash
# Start MySQL service
sudo systemctl start mysql
sudo systemctl enable mysql

# Create database and user
sudo mysql -u root -e "
CREATE DATABASE IF NOT EXISTS flask_auth_db;
CREATE USER IF NOT EXISTS 'flask_user'@'localhost' IDENTIFIED BY 'flask_password';
GRANT ALL PRIVILEGES ON flask_auth_db.* TO 'flask_user'@'localhost';
ALTER USER 'flask_user'@'localhost' IDENTIFIED WITH mysql_native_password BY 'flask_password';
FLUSH PRIVILEGES;
"
```

### 3. Environment Configuration

Create/update `.env` file:

```env
DATABASE_URI=mysql+pymysql://flask_user:flask_password@localhost/flask_auth_db
JWT_SECRET_KEY=your-super-secret-jwt-key-change-this-in-production
SECRET_KEY=your-flask-secret-key-change-this-in-production
DEBUG=True
```

### 4. Apache Web Server & phpMyAdmin Setup

```bash
# Configure Apache for phpMyAdmin
sudo ln -s /etc/phpmyadmin/apache.conf /etc/apache2/conf-available/phpmyadmin.conf
sudo a2enconf phpmyadmin

# Enable required Apache modules
sudo a2enmod rewrite
sudo a2enmod php8.4

# Restart Apache to apply changes
sudo systemctl restart apache2

# Verify Apache status
sudo systemctl status apache2

# Access phpMyAdmin web interface at: http://localhost/phpmyadmin
# Login Credentials:
# Username: flask_user
# Password: flask_password
# Database: flask_auth_db
```

**Apache Service Management:**
```bash
# Start Apache
sudo systemctl start apache2

# Stop Apache
sudo systemctl stop apache2

# Restart Apache
sudo systemctl restart apache2

# Reload Apache configuration
sudo systemctl reload apache2

# Check Apache status
sudo systemctl status apache2
```

## 🚀 Running the Application

### Start the Flask Server

```bash
# Activate virtual environment
cd /home/dip-roy/Login-and-Registration-System/flask-auth-app
source venv/bin/activate

# Run the application
cd src
python3 app.py
```

The server will start on `http://127.0.0.1:7000`

### Application Startup Process

1. **Database Connection**: Connects to MySQL using `.env` configuration
2. **ORM Initialization**: Sets up SQLAlchemy ORM for database operations
3. **Table Creation**: Automatically creates/updates database tables using ORM models
4. **Extension Initialization**: Sets up bcrypt, SQLAlchemy, and JWT
5. **Route Registration**: Registers authentication and main routes
6. **Debug Mode**: Enables hot reloading in development

### ORM (Object-Relational Mapping) Features

- **Model-Based Database Operations**: User model defined in `models/user.py`
- **Automatic Table Generation**: SQLAlchemy creates tables from model definitions
- **Type Safety**: ORM ensures data type consistency
- **Relationship Management**: Easy handling of database relationships
- **Query Builder**: Intuitive query syntax using Python objects
- **Migration Support**: Schema changes handled through model updates

## 📡 API Endpoints

### Base URL: `http://127.0.0.1:7000`

#### **Authentication Routes**

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/` | Welcome message | ❌ |
| GET | `/auth/test` | Test auth blueprint | ❌ |
| POST | `/auth/register` | Register new user | ❌ |
| POST | `/auth/login` | Login user | ❌ |
| GET | `/auth/profile` | Get user profile | ✅ |
| GET | `/auth/protected` | Test protected route | ✅ |

#### **Request/Response Examples**

##### Register User
```bash
curl -X POST http://127.0.0.1:7000/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "SecurePass123"
  }'
```

**Response:**
```json
{
  "message": "User registered successfully",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "created_at": "2025-08-11T02:30:00.000000",
    "updated_at": "2025-08-11T02:30:00.000000"
  }
}
```

##### Login User
```bash
curl -X POST http://127.0.0.1:7000/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "SecurePass123"
  }'
```

**Response:**
```json
{
  "message": "Login successful",
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "created_at": "2025-08-11T02:30:00.000000",
    "updated_at": "2025-08-11T02:30:00.000000"
  }
}
```

##### Access Protected Route
```bash
curl -X GET http://127.0.0.1:7000/auth/profile \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## 🔒 Authentication Flow

1. **Register** → User account created with hashed password
2. **Login** → JWT token generated and returned
3. **Protected Routes** → Include `Authorization: Bearer <token>` header
4. **Token Validation** → Server validates token on each protected request
5. **Token Expiry** → Tokens expire after 24 hours (configurable)

## 🗄️ Database Management

### SQLAlchemy ORM Operations

The application uses SQLAlchemy ORM for all database operations:

```python
# User model with ORM (from models/user.py)
class User(db.Model):
    __tablename__ = 'users'
    
    id = db.Column(db.Integer, primary_key=True)
    email = db.Column(db.String(120), unique=True, nullable=False)
    password_hash = db.Column(db.String(255), nullable=False)
    created_at = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, nullable=False, default=datetime.utcnow, onupdate=datetime.utcnow)
```

**ORM Benefits:**
- **Type Safety**: Automatic data type validation
- **Query Builder**: Python-based query construction
- **Relationship Management**: Easy foreign key relationships
- **Automatic Migrations**: Schema changes through model updates

### Using the CLI Database Viewer

```bash
# View all users via ORM
python3 view_database.py

# View table structure
python3 view_database.py --structure
```

### Using phpMyAdmin Web Interface (Apache Server)

**Access via Apache Web Server:**
- **URL**: http://localhost/phpmyadmin
- **Server**: Apache HTTP Server
- **PHP Version**: 8.4+ with Apache module
- **Username**: `flask_user`
- **Password**: `flask_password`
- **Database**: `flask_auth_db`

**phpMyAdmin Features:**
- **Web-based GUI**: Full database management through browser
- **Query Editor**: Execute SQL queries directly
- **Table Management**: Create, modify, and delete tables
- **Data Export/Import**: Backup and restore database
- **User Management**: Manage database users and permissions
- **Apache Integration**: Seamless integration with Apache web server

### Database Schema (ORM-Generated)

**Users Table (Created by SQLAlchemy ORM):**
```sql
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    INDEX idx_email (email)
);
```

## 🧪 Testing

### Automated API Testing

```bash
# Run comprehensive API tests
chmod +x test_api.sh
./test_api.sh
```

### Manual Testing Commands

```bash
# Test registration
curl -X POST http://127.0.0.1:7000/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email": "test@example.com", "password": "TestPass123"}'

# Test login
curl -X POST http://127.0.0.1:7000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email": "test@example.com", "password": "TestPass123"}'

# Test protected route (replace TOKEN with actual JWT)
curl -X GET http://127.0.0.1:7000/auth/protected \
  -H "Authorization: Bearer TOKEN"
```

## 🔐 Security Features

### Password Requirements
- Minimum 8 characters
- At least 1 uppercase letter
- At least 1 lowercase letter  
- At least 1 digit

### Email Validation
- Valid email format using regex pattern
- Unique email constraint in database

### JWT Security
- Tokens signed with secret key
- 24-hour expiration time
- Bearer token authentication

### Password Hashing
- bcrypt with salt rounds
- Secure password storage
- Password verification on login

## ⚙️ Configuration

### Environment Variables (.env)
```env
DATABASE_URI=mysql+pymysql://username:password@host/database
JWT_SECRET_KEY=your-jwt-secret-key
SECRET_KEY=your-flask-secret-key
DEBUG=True/False
```

### Application Settings (config.py)
- Database connection strings
- JWT configuration
- Debug mode settings
- Security keys

## 🔧 Troubleshooting

### Common Issues

1. **Port Already in Use**
   ```bash
   # Change port in src/app.py
   app.run(debug=True, host='127.0.0.1', port=7001)
   ```

2. **Database Connection Error**
   ```bash
   # Check MySQL service
   sudo systemctl status mysql
   
   # Verify user credentials
   mysql -u flask_user -p flask_auth_db
   ```

3. **Apache Server Issues**
   ```bash
   # Check Apache status
   sudo systemctl status apache2
   
   # Restart Apache
   sudo systemctl restart apache2
   
   # Check Apache error logs
   sudo tail -f /var/log/apache2/error.log
   
   # Test Apache configuration
   sudo apache2ctl configtest
   ```

4. **phpMyAdmin Access Issues**
   ```bash
   # Verify phpMyAdmin configuration
   sudo a2enconf phpmyadmin
   
   # Check if phpMyAdmin is properly linked
   ls -la /etc/apache2/conf-available/phpmyadmin.conf
   
   # Reload Apache configuration
   sudo systemctl reload apache2
   ```

5. **ORM Model Issues**
   ```bash
   # Drop and recreate tables (development only)
   python3 -c "
   from src.app import create_app
   from src.models import db
   app = create_app()
   with app.app_context():
       db.drop_all()
       db.create_all()
   "
   ```

6. **Module Not Found**
   ```bash
   # Ensure virtual environment is activated
   source venv/bin/activate
   pip install -r requirements.txt
   ```

7. **Permission Denied**
   ```bash
   # Fix file permissions
   chmod +x test_api.sh
   
   ```

### Debug Mode

Enable detailed logging by setting `DEBUG=True` in `.env` file.

## 📝 Development Notes

### Adding New Routes
1. Create route function in appropriate blueprint
2. Add authentication decorator if needed
3. Update API documentation
4. Add tests to test_api.sh

### Working with SQLAlchemy ORM
1. **Adding New Models**: Create model classes in `models/` directory
2. **Database Relationships**: Use `db.relationship()` for model associations
3. **Query Operations**: Use ORM methods like `User.query.filter_by()`
4. **Model Validation**: Add validation methods to model classes

### Database Schema Changes with ORM
1. **Update Model Definition**: Modify model in `models/user.py`
2. **Development Environment**: Drop and recreate tables
   ```bash
   python3 -c "
   from src.app import create_app
   from src.models import db
   app = create_app()
   with app.app_context():
       db.drop_all()
       db.create_all()
   "
   ```
3. **Production Environment**: Use Flask-Migrate for schema migrations
4. **Model Validation**: Test model changes with unit tests

### Apache & phpMyAdmin Maintenance
1. **Regular Updates**: Keep Apache and phpMyAdmin updated
2. **Security Configuration**: Configure Apache security headers
3. **Log Monitoring**: Monitor Apache access and error logs
4. **Backup Strategy**: Regular database backups via phpMyAdmin

### Security Considerations
- Change default secrets in production
- Use HTTPS in production
- Implement rate limiting
- Add input sanitization
- Regular security audits
- Keep Apache server updated
- Configure proper Apache security headers

## 🚀 Production Deployment

### Production Checklist
- [ ] Change all secret keys
- [ ] Set `DEBUG=False`
- [ ] Use production database
- [ ] Enable HTTPS
- [ ] Configure reverse proxy (nginx or Apache)
- [ ] Secure Apache server configuration
- [ ] Set up monitoring and logging
- [ ] Implement rate limiting
- [ ] Database backups
- [ ] Update Apache and phpMyAdmin to latest versions
- [ ] Configure Apache security headers
- [ ] Set up SSL certificates for Apache

### Production Server Setup
```bash
# Install production WSGI server
pip install gunicorn

# Run Flask app with gunicorn
gunicorn --bind 0.0.0.0:8000 --workers 4 app:app

# Configure Apache as reverse proxy (optional)
sudo a2enmod proxy
sudo a2enmod proxy_http
sudo a2enmod ssl
```

### Apache Production Configuration
```apache
# Example Apache virtual host for production
<VirtualHost *:80>
    ServerName your-domain.com
    
    # Redirect HTTP to HTTPS
    Redirect permanent / https://your-domain.com/
</VirtualHost>

<VirtualHost *:443>
    ServerName your-domain.com
    
    # SSL Configuration
    SSLEngine on
    SSLCertificateFile /path/to/certificate.crt
    SSLCertificateKeyFile /path/to/private.key
    
    # Proxy Flask app
    ProxyPass /api/ http://127.0.0.1:8000/
    ProxyPassReverse /api/ http://127.0.0.1:8000/
    
    # Serve phpMyAdmin (restrict access)
    <Location "/phpmyadmin">
        Require ip 127.0.0.1
        Require ip your-admin-ip
    </Location>
</VirtualHost>
```

## 📚 Dependencies

```txt
Flask==2.3.3
Flask-SQLAlchemy==3.0.5
Flask-Bcrypt==1.0.1
PyJWT==2.8.0
PyMySQL==1.1.0
python-dotenv==1.0.0
email-validator==2.0.0
```

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/new-feature`)
3. Commit changes (`git commit -am 'Add new feature'`)
4. Push to branch (`git push origin feature/new-feature`)
5. Create Pull Request



---

**🎉 My Flask Authentication System is ready to use!**

For support or questions, please check the troubleshooting section or create an issue.