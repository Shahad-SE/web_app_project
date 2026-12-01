#from django.shortcuts import render
import json
from django.contrib.auth import authenticate
from django.contrib.auth.models import User
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from .models import Profile
# Create your views here.

# Register API
@csrf_exempt
def register(request):
    if request.method == 'POST':
        data = json.loads(request.body)
        username = data.get('username')
        email = data.get('email')
        password = data.get('password')
        role = data.get('role')
        if role not in ['seller', 'buyer']:
            return JsonResponse({'success': False,'error': 'Role must be either seller or buyer'})
        if User.objects.filter(username=username).exists():
            return JsonResponse({'success': False,'error': 'Username already exists'})
        # create user account
        user = User.objects.create_user(username=username, email=email, password=password)
        # create profile
        Profile.objects.create(user=user, role=role)
        return JsonResponse({'success': True, 'message': 'User created successfully'})
    return JsonResponse({'success': False, 'error': 'Invalid request method'})

# Login API
@csrf_exempt
def login(request):
    if request.method == 'POST':
        data = json.loads(request.body)
        username = data.get('username')
        password = data.get('password')
        user = authenticate(username=username, password=password)
        if user is not None:
            if user.is_superuser:
               role = 'admin'
            else:
                role = Profile.objects.get(user=user).role
            return JsonResponse({'success': True, 'user_id': user.id, 'username': user.username, 'role': role})
        else:
            return JsonResponse({'success': False, 'error': 'Invalid username or password'})
    return JsonResponse({'success': False, 'error': 'Invalid request method'})