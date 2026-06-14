import math
from django.shortcuts import render, get_object_or_404
from django.db.models import Avg
from .models import Restaurant, Review, MenuCategory

def calculate_distance(lat1, lon1, lat2, lon2):
    return math.sqrt((lat2 - lat1)**2 + (lon2 - lon1)**2) * 111.0

def restaurant_list(request):
    restaurants = Restaurant.objects.annotate(avg_rating=Avg('reviews__rating'))
    menu_categories = MenuCategory.objects.all()

    search_name = request.GET.get('name', '')
    search_menu = request.GET.get('menu', '')
    search_location = request.GET.get('location', '')
    search_radius = request.GET.get('radius', '')

    PREDEFINED_LOCATIONS = {
        'stare_miasto': (52.408, 16.934),
        'piotrowo': (52.402, 16.949),
        'rataje': (52.385, 16.960),
        'winogrady': (52.433, 16.933),
        'jezyce': (52.413, 16.903),
        'wilda': (52.390, 16.924),
        'lazarz': (52.395, 16.892),
        'grunwald': (52.393, 16.865),
        'piatkowo': (52.455, 16.915),
    }

    if search_name:
        restaurants = restaurants.filter(name__icontains=search_name)
    if search_menu:
        restaurants = restaurants.filter(menu_categories__id=search_menu)
    
    restaurants = restaurants.distinct()
    restaurants_with_distance = []
    
    for restaurant in restaurants:
        if search_location in PREDEFINED_LOCATIONS:
            u_lat, u_lon = PREDEFINED_LOCATIONS[search_location]
            
            dist = calculate_distance(u_lat, u_lon, restaurant.latitude, restaurant.longitude)
            restaurant.distance = dist
            
            if search_radius:
                try:
                    max_dist = float(search_radius)
                    if dist <= max_dist:
                        restaurants_with_distance.append(restaurant)
                except ValueError:
                    restaurants_with_distance.append(restaurant)
            else:
                restaurants_with_distance.append(restaurant)
        else:
            restaurant.distance = None
            restaurants_with_distance.append(restaurant)

    restaurants_with_distance.sort(key=lambda r: getattr(r, 'distance', 9999) or 9999)

    context = {
        'restaurants': restaurants_with_distance,
        'menu_categories': menu_categories,
        'search_name': search_name,
        'search_menu': search_menu,
        'search_location': search_location,
        'search_radius': search_radius,
    }
    return render(request, 'core/restaurant_list.html', context)

def restaurant_detail(request, pk):
    restaurant = get_object_or_404(Restaurant, pk=pk)
    reviews = restaurant.reviews.all().order_by('-created_at')
    avg_rating = reviews.aggregate(Avg('rating'))['rating__avg']
    if avg_rating is not None:
        avg_rating = round(avg_rating, 1)

    context = {
        'restaurant': restaurant,
        'reviews': reviews,
        'avg_rating': avg_rating,
    }
    return render(request, 'core/restaurant_detail.html', context)