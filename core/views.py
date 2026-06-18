import math
from django.shortcuts import render, get_object_or_404
from django.db.models import Avg
from .models import Restaurant, Review, MenuCategory
from .forms import CustomUserCreationForm
from django.contrib.auth import login
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.shortcuts import render, redirect, get_object_or_404
from .forms import RestaurantForm, ReviewForm
from django.core.exceptions import PermissionDenied
from django.db.models.expressions import RawSQL

# funkcja obliczająca odległość między lokalami (na podstawie twierdzenia Pitagorasa)
def calculate_distance(lat1, lon1, lat2, lon2):
    return math.sqrt((lat2 - lat1)**2 + (lon2 - lon1)**2) * 111.0 # 1 stopień = ok. 111 km

# lista restauracji
def restaurant_list(request):
    restaurants = Restaurant.objects.annotate(avg_rating=Avg('reviews__rating')) # pobranie obiektów i obliczenie średniej oceny
    menu_categories = MenuCategory.objects.all()

    # pobieranie zapytań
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
        restaurants = restaurants.filter(name__icontains=search_name) # zawiera bez rozróżniania wielkości liter

    if search_menu:
        restaurants = restaurants.filter(menu_categories__id=search_menu)
    
    restaurants = restaurants.distinct()
    restaurants_with_distance = []
    
    for restaurant in restaurants:
        if search_location in PREDEFINED_LOCATIONS:
            u_lat, u_lon = PREDEFINED_LOCATIONS[search_location]
            
            dist = calculate_distance(u_lat, u_lon, restaurant.latitude, restaurant.longitude).__round__(1)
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

# szczegóły danej restauracji
def restaurant_detail(request, pk):
    restaurant = get_object_or_404(Restaurant, pk=pk) # znalezienie po PK
    reviews = restaurant.reviews.all().order_by('-created_at') # opinie sortowane po dacie

    avg_rating = reviews.aggregate(Avg('rating'))['rating__avg'] # obliczenie średniej
    if avg_rating is not None:
        avg_rating = round(avg_rating, 1)

    user_review = None

    # opinia użytkownika
    if request.user.is_authenticated:
        user_review = Review.objects.filter(restaurant=restaurant, user=request.user).first()

    # formularz opinii 
    if request.method == 'POST':
        if not request.user.is_authenticated or user_review: # użytkownik nie jest zalogowany lub istnieje już jego opinia
            return redirect('restaurant_detail', pk=restaurant.pk)

        form = ReviewForm(request.POST)
        if form.is_valid():
            review = form.save(commit=False)
            review.restaurant = restaurant
            review.user = request.user
            review.save()
            return redirect('restaurant_detail', pk=restaurant.pk)
    else:
        form = ReviewForm()

    context = {
        'restaurant': restaurant,
        'reviews': reviews,
        'avg_rating': avg_rating,
        'user_review': user_review,
        'form': form,
    }
    return render(request, 'core/restaurant_detail.html', context)

# rejestracja
def register(request):
    if request.method == 'POST':
        form = CustomUserCreationForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            return redirect('restaurant_list')
    else:
        form = CustomUserCreationForm()
        
    return render(request, 'registration/register.html', {'form': form})

# utworzenie strony restauracji
@login_required
def restaurant_create(request):
    if request.method == 'POST':
        form = RestaurantForm(request.POST, request.FILES)
        if form.is_valid():
            restaurant = form.save(commit=False)
            restaurant.created_by = request.user
            restaurant.save()
            form.save_m2m() # wiele do wielu

            new_cats_string = form.cleaned_data.get('new_categories') # nowe kategorie
            
            if new_cats_string:
                cat_names = [name.strip().capitalize() for name in new_cats_string.split(',') if name.strip()]
                
                for cat_name in cat_names:
                    category_obj, created = MenuCategory.objects.get_or_create(name=cat_name)
                    
                    restaurant.menu_categories.add(category_obj)
                    
            return redirect('restaurant_detail', pk=restaurant.pk)
    else:
        form = RestaurantForm()
        
    return render(request, 'core/restaurant_form.html', {'form': form})

# usuwanie restauracji
@login_required
def restaurant_delete(request, pk):
    restaurant = get_object_or_404(Restaurant, pk=pk)

    if restaurant.created_by != request.user: # ochrona przed nieuprawnionym skasowaniem
        raise PermissionDenied("Nie masz uprawnień do usunięcia tej restauracji.")

    if request.method == 'POST':
        restaurant.delete()
        return redirect('restaurant_list')

    return render(request, 'core/restaurant_confirm_delete.html', {'restaurant': restaurant})

# usuwanie opinii
@login_required
def review_delete(request, pk):
    review = get_object_or_404(Review, pk=pk)
    
    if review.user != request.user: # ochrona przed nieuprawnionym skasowaniem
        raise PermissionDenied("Nie masz uprawnień do usunięcia tej opinii.")
        
    restaurant_pk = review.restaurant.pk
    
    if request.method == 'POST':
        review.delete()
        return redirect('restaurant_detail', pk=restaurant_pk)

    return render(request, 'core/review_confirm_delete.html', {'review': review})

# wyszukiwanie opinii
@login_required
def review_search(request):
    query = request.GET.get('q', '').strip()
    reviews = []
    
    # wyszukiwanie pelnotekstowe
    if query:
        reviews = Review.objects.annotate(
            match=RawSQL("MATCH(comment) AGAINST (%s IN NATURAL LANGUAGE MODE)", (query,))
        ).filter(match__gt=0).order_by('-match', '-created_at')

    return render(request, 'core/review_search.html', {'reviews': reviews, 'query': query})