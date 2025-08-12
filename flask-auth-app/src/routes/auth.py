from flask import Blueprint, request, jsonify, current_app
from models.user import User, db
from utils.jwt_helper import create_token, token_required
import traceback

auth = Blueprint('auth', __name__, url_prefix='/auth')

@auth.route('/register', methods=['POST'])
def register():
    """Register a new user"""
    try:
        # Get JSON data
        data = request.get_json()
        current_app.logger.info(f"Registration attempt: {data}")
        
        if not data:
            return jsonify({'message': 'No data provided'}), 400
        
        email = data.get('email', '').strip().lower()
        password = data.get('password', '')
        
        # Validation
        if not email or not password:
            return jsonify({'message': 'Email and password are required'}), 400
        
        if not User.validate_email(email):
            return jsonify({'message': 'Invalid email format'}), 400
        
        is_valid, msg = User.validate_password(password)
        if not is_valid:
            return jsonify({'message': msg}), 400
        
        # Check if user already exists
        existing_user = User.query.filter_by(email=email).first()
        if existing_user:
            return jsonify({'message': 'User already exists'}), 409
        
        # Create new user
        new_user = User(email=email)
        new_user.set_password(password)
        
        db.session.add(new_user)
        db.session.commit()
        
        current_app.logger.info(f"User registered successfully: {new_user.id}")
        
        return jsonify({
            'message': 'User registered successfully',
            'user': new_user.to_dict()
        }), 201
        
    except Exception as e:
        db.session.rollback()
        current_app.logger.error(f"Registration error: {str(e)}")
        current_app.logger.error(traceback.format_exc())
        return jsonify({'message': 'Registration failed', 'error': str(e)}), 500

@auth.route('/login', methods=['POST'])
def login():
    """Login user and return JWT token"""
    try:
        data = request.get_json()
        
        if not data:
            return jsonify({'message': 'No data provided'}), 400
        
        email = data.get('email', '').strip().lower()
        password = data.get('password', '')
        
        if not email or not password:
            return jsonify({'message': 'Email and password are required'}), 400
        
        # Find user
        user = User.query.filter_by(email=email).first()
        
        if not user or not user.check_password(password):
            return jsonify({'message': 'Invalid email or password'}), 401
        
        # Create token
        token = create_token(user.id)
        if not token:
            return jsonify({'message': 'Failed to create token'}), 500
        
        return jsonify({
            'message': 'Login successful',
            'access_token': token,
            'user': user.to_dict()
        }), 200
        
    except Exception as e:
        current_app.logger.error(f"Login error: {str(e)}")
        return jsonify({'message': 'Login failed'}), 500

@auth.route('/profile', methods=['GET'])
@token_required
def profile(current_user_id):
    """Get current user profile"""
    try:
        user = User.query.get(current_user_id)
        if not user:
            return jsonify({'message': 'User not found'}), 404
        
        return jsonify({
            'message': 'Profile retrieved successfully',
            'user': user.to_dict()
        }), 200
        
    except Exception as e:
        current_app.logger.error(f"Profile error: {str(e)}")
        return jsonify({'message': 'Failed to get profile'}), 500

@auth.route('/protected', methods=['GET'])
@token_required
def protected(current_user_id):
    """Protected route example"""
    return jsonify({
        'message': 'Access granted to protected route',
        'user_id': current_user_id
    }), 200

@auth.route('/users', methods=['GET'])
@token_required
def get_all_users(current_user_id):
    """Get all users (protected route)"""
    try:
        # Get query parameters for pagination (optional)
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        
        # Limit per_page to prevent excessive data transfer
        per_page = min(per_page, 100)
        
        current_app.logger.info(f"Getting all users - Page: {page}, Per page: {per_page}")
        
        # Query all users with pagination
        users_query = User.query.paginate(
            page=page, 
            per_page=per_page, 
            error_out=False
        )
        
        # Convert users to dictionary format
        users_list = [user.to_dict() for user in users_query.items]
        
        # Get total count
        total_users = User.query.count()
        
        current_app.logger.info(f"Retrieved {len(users_list)} users out of {total_users} total")
        
        return jsonify({
            'message': 'Users retrieved successfully',
            'users': users_list,
            'pagination': {
                'page': page,
                'per_page': per_page,
                'total': total_users,
                'pages': users_query.pages,
                'has_next': users_query.has_next,
                'has_prev': users_query.has_prev
            }
        }), 200
        
    except Exception as e:
        current_app.logger.error(f"Get all users error: {str(e)}")
        current_app.logger.error(traceback.format_exc())
        return jsonify({'message': 'Failed to retrieve users'}), 500

@auth.route('/test', methods=['GET'])
def test():
    """Test route to check if auth blueprint is working"""
    return jsonify({'message': 'Auth blueprint is working!', 'available_endpoints': [
        'POST /auth/register - Register new user',
        'POST /auth/login - Login user', 
        'GET /auth/profile - Get user profile (requires token)',
        'GET /auth/protected - Test protected route (requires token)',
        'GET /auth/users - Get all users with pagination (requires token)',
        'GET /auth/test - This test endpoint'
    ]}), 200