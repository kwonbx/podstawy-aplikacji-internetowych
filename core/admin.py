from django.contrib import admin
from .models import MenuCategory, Restaurant, Review

admin.site.register(MenuCategory)
admin.site.register(Restaurant)
admin.site.register(Review)