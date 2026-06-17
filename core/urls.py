from django.urls import path
from . import views

urlpatterns = [
    path('', views.restaurant_list, name='restaurant_list'),
    path('restaurant/new/', views.restaurant_create, name='restaurant_create'),
    path('restaurant/<int:pk>/', views.restaurant_detail, name='restaurant_detail'),
    path('register/', views.register, name='register'),
    path('restaurant/<int:pk>/delete/', views.restaurant_delete, name='restaurant_delete'),
    path('review/<int:pk>/delete/', views.review_delete, name='review_delete'),
    path('reviews/search/', views.review_search, name='review_search'),
]