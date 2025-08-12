from datetime import datetime, timedelta
import jwt
from flask import current_app

def create_token(user_id):
    """Create JWT token for user"""
    try:
        expiration = datetime.utcnow() + timedelta(days=1)
        payload = {
            'sub': user_id,
            'exp': expiration,
            'iat': datetime.utcnow()
        }
        token = jwt.encode(payload, current_app.config['JWT_SECRET_KEY'], algorithm='HS256')
        return token
    except Exception as e:
        return None

def decode_token(token):
    """Decode JWT token and return user_id"""
    try:
        payload = jwt.decode(token, current_app.config['JWT_SECRET_KEY'], algorithms=['HS256'])
        return payload['sub']
    except jwt.ExpiredSignatureError:
        return None
    except jwt.InvalidTokenError:
        return None

def token_required(f):
    """Decorator for protecting routes with JWT"""
    from functools import wraps
    from flask import request, jsonify
    
    @wraps(f)
    def decorated(*args, **kwargs):
        token = None
        
        # Get token from header
        if 'Authorization' in request.headers:
            auth_header = request.headers['Authorization']
            try:
                token = auth_header.split(" ")[1]  # Bearer <token>
            except IndexError:
                return jsonify({'message': 'Invalid token format'}), 401
        
        if not token:
            return jsonify({'message': 'Token is missing'}), 401
        
        user_id = decode_token(token)
        if user_id is None:
            return jsonify({'message': 'Token is invalid or expired'}), 401
        
        # Add user_id to kwargs so it can be used in the route
        kwargs['current_user_id'] = user_id
        return f(*args, **kwargs)
    
    return decorated