from django.db import models
from django.contrib.auth.models import User
# Create your models here.
# Profile & Course
class Profile(models.Model):
    ROLES=[('seller', 'Seller'),('buyer', 'Buyer')]
    user = models.OneToOneField(User, on_delete=models.CASCADE)
    role = models.CharField(max_length=10, choices=ROLES)
    bio=models.TextField(blank=True)
    def __str__(self):
        return f"{self.user.username} ({self.role})"

class Course(models.Model):
    code=models.CharField(max_length=20, unique=True)
    name=models.CharField(max_length=150)
    description=models.TextField(blank=True)
    def __str__(self):
        return f"{self.name} - {self.code}"

class Product(models.Model):
    TYPES=[('summary', 'Summary'), ('video', 'Video')]
    seller=models.ForeignKey(User, on_delete=models.CASCADE, related_name='products')
    course=models.ForeignKey(Course, on_delete=models.CASCADE)
    type=models.CharField(max_length=10, choices=TYPES)
    title=models.CharField(max_length=200)
    description=models.TextField(blank=True)
    price=models.DecimalField(max_digits=5, decimal_places=2)
    file=models.FileField(upload_to='products/', blank=True)
    is_active=models.BooleanField(default=True)
    created_at=models.DateTimeField(auto_now_add=True)
    def __str__(self):
        return self.title


# PROTECT: prevents deleting a product that has orders
class Order(models.Model):
    buyer=models.ForeignKey(User, on_delete=models.CASCADE, related_name='orders')
    product=models.ForeignKey(Product, on_delete=models.PROTECT)
    price_paid=models.DecimalField(max_digits=5, decimal_places=2)
    commission = models.DecimalField(max_digits=5, decimal_places=2)
    seller_earning = models.DecimalField(max_digits=5, decimal_places=2)
    created_at=models.DateTimeField(auto_now_add=True)
    PAYMENT_METHODS=[('mada', 'Mada'), ('visa', 'Visa'), ('apple_pay', 'Apple Pay')]
    payment_method=models.CharField(max_length=20, choices=PAYMENT_METHODS, default='mada')
    payment_status=models.CharField(max_length=10, default='paid')
    
    def __str__(self):
        return f"Order {self.id} by {self.buyer.username}"
