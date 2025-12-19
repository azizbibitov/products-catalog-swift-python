from django.urls import path
from .views import UserFavoritesList, toggle_favorite

urlpatterns = [
    path('', UserFavoritesList.as_view(), name='user-favorites'),
    path('toggle/<int:product_id>/', toggle_favorite, name='toggle-favorite'),
]
