from django import forms
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import User
from django.core.exceptions import ValidationError
from .models import Restaurant, MenuCategory, Review

# formularz rejestracji na podstawie gotowego szablonu + pole adresu email
class CustomUserCreationForm(UserCreationForm):
    email = forms.EmailField(required=True, label='Adres e-mail')

    class Meta(UserCreationForm.Meta):
        model = User
        fields = UserCreationForm.Meta.fields + ('email',)

    def clean_email(self):
        email = self.cleaned_data.get('email')
        
        if User.objects.filter(email=email).exists():
            raise ValidationError("Konto z tym adresem e-mail już istnieje. Zaloguj się lub użyj innego adresu.")
        
        return email

# dodawanie restauracji 
class RestaurantForm(forms.ModelForm):
    new_categories = forms.CharField(
        required=False,
        label='Brak na liście? Dodaj nowe kategorie (po przecinku)',
        widget=forms.TextInput(attrs={
            'class': 'search-input',
            'placeholder': 'np. Kebab, Fusion, Wege'
        })
    )

    field_order = ['name', 'address', 'latitude', 'longitude', 'menu_categories', 'new_categories', 'photo']
    
    class Meta:
        model = Restaurant
        fields = ['name', 'address', 'latitude', 'longitude', 'menu_categories', 'photo']
        labels = {
            'name': 'Nazwa restauracji',
            'address': 'Adres',
            'latitude': 'Szerokość geograficzna (Lat)',
            'longitude': 'Długość geograficzna (Lon)',
            'menu_categories': 'Rodzaje menu (przytrzymaj Ctrl, by wybrać kilka)',
            'photo': 'Zdjęcie lokalu'
        }

        widgets = {
            'name': forms.TextInput(attrs={'class': 'search-input'}),
            'address': forms.TextInput(attrs={'class': 'search-input'}),
            'latitude': forms.NumberInput(attrs={'class': 'search-input', 'step': '0.000001'}),
            'longitude': forms.NumberInput(attrs={'class': 'search-input', 'step': '0.000001'}),
            'menu_categories': forms.SelectMultiple(attrs={'class': 'search-select', 'style': 'height: 120px;'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['menu_categories'].required = False

    def clean(self):
        cleaned_data = super().clean()
        
        menu_categories = cleaned_data.get('menu_categories')
        new_categories = cleaned_data.get('new_categories')

        if not menu_categories and not new_categories:
            raise ValidationError(
                "Musisz wybrać co najmniej jeden rodzaj menu z listy lub wpisać nową kategorię poniżej."
            )

        return cleaned_data
    
class ReviewForm(forms.ModelForm):
    class Meta:
        model = Review
        fields = ['rating', 'comment']
        widgets = {
            'rating': forms.NumberInput(attrs={'class': 'search-input', 'min': 1, 'max': 5, 'style': 'min-width: 30px;'}),
            'comment': forms.Textarea(attrs={'class': 'search-input', 'rows': 3, 'placeholder': 'Napisz komentarz (opcjonalnie)', 'style': 'min-width: 780px; max-width: 780px; min-height: 100px; max-height: 100px'}),
        }