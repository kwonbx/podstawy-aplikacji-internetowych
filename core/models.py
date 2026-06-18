from django.db import models
from django.contrib.auth.models import User
from django.core.validators import MinValueValidator, MaxValueValidator

# rodzaj serwowanego menu - tylko nazwa
class MenuCategory(models.Model):
    name = models.CharField(max_length=100, unique=True, verbose_name="Rodzaj menu")

    def __str__(self):
        return self.name

# restauracja
class Restaurant(models.Model):
    name = models.CharField(max_length=200, verbose_name="Nazwa")
    address = models.CharField(max_length=255, verbose_name="Adres")
    latitude = models.FloatField(verbose_name="Szerokość geograficzna")
    longitude = models.FloatField(verbose_name="Długość geograficzna")
    menu_categories = models.ManyToManyField(MenuCategory, verbose_name="Rodzaje menu")
    photo = models.ImageField(upload_to='restaurant_photos/', blank=True, null=True, verbose_name="Zdjęcie")
    created_by = models.ForeignKey(User, on_delete=models.CASCADE, related_name='created_restaurants')

    def __str__(self):
        return self.name

# opinia
class Review(models.Model):
    restaurant = models.ForeignKey(Restaurant, on_delete=models.CASCADE, related_name='reviews')
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    rating = models.IntegerField(validators=[MinValueValidator(1), MaxValueValidator(5)], verbose_name="Ocena (1-5)")
    comment = models.TextField(blank=True, null=True, verbose_name="Komentarz")
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        unique_together = ('restaurant', 'user')

    def __str__(self):
        return f"{self.rating}/5 - {self.restaurant.name} ({self.user.username})"