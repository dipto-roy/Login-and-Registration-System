from flask import Flask, jsonify 
from flask_bcrypt import Bcrypt 
from config import Config
from models.user import db
import logging
import traceback

def create_app():
    """Application factory"""
    app = Flask(__name__)
    app.config.from_object(Config)
    
    # Configure logging
    logging.basicConfig(level=logging.DEBUG)
    app.logger.setLevel(logging.DEBUG)
    
    # Initialize extensions
    db.init_app(app)
    bcrypt = Bcrypt(app)
    
    # Store bcrypt in app extensions for access in models
    app.extensions['bcrypt'] = bcrypt
    
    # Register blueprints
    from routes.auth import auth
    from routes.main import main
    from routes.api import api
    
    app.register_blueprint(auth)
    app.register_blueprint(main)
    app.register_blueprint(api)
    
    # Add error handlers
    @app.errorhandler(500)
    def internal_error(error):
        app.logger.error(f"500 error: {str(error)}")
        return jsonify({'message': 'Internal server error'}), 500
    
    @app.errorhandler(404)
    def not_found(error):
        return jsonify({'message': 'Endpoint not found'}), 404
    
    # Create tables only if they don't exist (preserve data)
    with app.app_context():
        try:
            # Only create tables if they don't exist (preserve existing data)
            db.create_all()
            app.logger.info("Database tables created/verified successfully")
            
            # Test database connection
            from models.user import User
            test_count = User.query.count()
            app.logger.info(f"Database test successful. Current user count: {test_count}")
            
        except Exception as e:
            app.logger.error(f"Error creating database tables: {str(e)}")
            app.logger.error(traceback.format_exc())
    
    return app

if __name__ == '__main__':
    app = create_app()
    app.run(debug=True, host='127.0.0.1', port=3000)