from django.urls import path
from . import views

urlpatterns = [
    path('', views.restaurant_list, name='restaurant_list'), # strona główna z listą restauracji
    path('restaurant/new/', views.restaurant_create, name='restaurant_create'), # tworzenie restauracji
    path('restaurant/<int:pk>/', views.restaurant_detail, name='restaurant_detail'), # wybrana restauracja z listy
    path('register/', views.register, name='register'), # rejestracja
    path('restaurant/<int:pk>/delete/', views.restaurant_delete, name='restaurant_delete'), # potwierdzenie usunięcia restauracji
    path('review/<int:pk>/delete/', views.review_delete, name='review_delete'), # potwierdzenie usunięcia opinii
    path('reviews/search/', views.review_search, name='review_search'), # wyszukiwarka opinii
]