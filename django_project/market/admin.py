from django.contrib import admin
from .models import Profile, Course, Product, Order
# Register your models here.
for m in [Profile, Course, Product, Order]:
    admin.site.register(m)