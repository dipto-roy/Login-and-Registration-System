from flask import Blueprint, request, jsonify, current_app
from models.user import User, db
import traceback

# Create API blueprint
api = Blueprint('api', __name__, url_prefix='/api')

@api.route('/users', methods=['GET'])
def get_all_users_public():
    """Get all users without authentication (public endpoint)"""
    try:
        # Get pagination parameters
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        
        # Limit per_page to prevent overload
        if per_page > 100:
            per_page = 100
        
        # Get paginated users
        users_pagination = User.query.paginate(
            page=page,
            per_page=per_page,
            error_out=False
        )
        
        # Convert users to dictionary format
        users_list = []
        for user in users_pagination.items:
            user_data = {
                'id': user.id,
                'email': user.email,
                'created_at': user.created_at.isoformat() if user.created_at else None,
                'updated_at': user.updated_at.isoformat() if user.updated_at else None
            }
            users_list.append(user_data)
        
        # Get total count
        total_users = User.query.count()
        
        current_app.logger.info(f"Public API: Retrieved {len(users_list)} users out of {total_users} total")
        
        return jsonify({
            'message': 'Users retrieved successfully',
            'users': users_list,
            'pagination': {
                'page': page,
                'per_page': per_page,
                'total': total_users,
                'pages': users_pagination.pages,
                'has_next': users_pagination.has_next,
                'has_prev': users_pagination.has_prev
            },
            'note': 'This is a public endpoint - no authentication required'
        }), 200
        
    except Exception as e:
        current_app.logger.error(f"Public API - Get all users error: {str(e)}")
        current_app.logger.error(traceback.format_exc())
        return jsonify({'message': 'Failed to retrieve users'}), 500

@api.route('/users/count', methods=['GET'])
def get_users_count():
    """Get total number of users (public endpoint)"""
    try:
        total_users = User.query.count()
        
        return jsonify({
            'message': 'User count retrieved successfully',
            'total_users': total_users
        }), 200
        
    except Exception as e:
        current_app.logger.error(f"Public API - Get user count error: {str(e)}")
        return jsonify({'message': 'Failed to get user count'}), 500

@api.route('/users/<int:user_id>', methods=['GET'])
def get_user_by_id(user_id):
    """Get a specific user by ID (public endpoint)"""
    try:
        user = User.query.get(user_id)
        
        if not user:
            return jsonify({'message': 'User not found'}), 404
        
        user_data = {
            'id': user.id,
            'email': user.email,
            'created_at': user.created_at.isoformat() if user.created_at else None,
            'updated_at': user.updated_at.isoformat() if user.updated_at else None
        }
        
        return jsonify({
            'message': 'User retrieved successfully',
            'user': user_data
        }), 200
        
    except Exception as e:
        current_app.logger.error(f"Public API - Get user by ID error: {str(e)}")
        return jsonify({'message': 'Failed to retrieve user'}), 500

@api.route('/health', methods=['GET'])
def health_check():
    """Health check endpoint"""
    try:
        # Test database connection
        user_count = User.query.count()
        
        return jsonify({
            'status': 'healthy',
            'message': 'API is running',
            'database': 'connected',
            'total_users': user_count,
            'timestamp': '2025-08-11T05:20:00.000000'
        }), 200
        
    except Exception as e:
        return jsonify({
            'status': 'unhealthy',
            'message': 'Database connection failed',
            'error': str(e)
        }), 500

@api.route('/', methods=['GET'])
def api_info():
    """API information endpoint"""
    return jsonify({
        'message': 'Public API v1.0',
        'description': 'Flask Authentication System Public API',
        'available_endpoints': {
            'GET /api/': 'API information (this endpoint)',
            'GET /api/health': 'Health check',
            'GET /api/users': 'Get all users with pagination (no auth required)',
            'GET /api/users/count': 'Get total user count (no auth required)',
            'GET /api/users/<id>': 'Get specific user by ID (no auth required)'
        },
        'pagination_params': {
            'page': 'Page number (default: 1)',
            'per_page': 'Users per page (default: 10, max: 100)'
        },
        'examples': {
            'get_all_users': '/api/users',
            'get_users_paginated': '/api/users?page=1&per_page=5',
            'get_user_by_id': '/api/users/1',
            'get_user_count': '/api/users/count'
        },
        'note': 'All endpoints in /api/ are public and do not require authentication'
    }), 200
