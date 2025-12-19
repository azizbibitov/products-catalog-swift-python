from rest_framework import generics, permissions
from rest_framework.permissions import AllowAny
from django.contrib.auth.models import User
from rest_framework.response import Response
from django.shortcuts import get_object_or_404 
from rest_framework.decorators import api_view, permission_classes
from .models import Favorite
from .serializers import FavoriteSerializer
from products.models import Product

# List favorites for current user
class UserFavoritesList(generics.ListAPIView):
    serializer_class = FavoriteSerializer
    permission_classes = [AllowAny]

    def get_queryset(self):
        return Favorite.objects.filter(user=self.request.user)

# Toggle favorite
@api_view(['POST'])
@permission_classes([AllowAny])
def toggle_favorite(request, product_id):
    # Use a test user for dev only
    user = User.objects.first()  # pick any existing user
    product = get_object_or_404(Product, id=product_id)
    favorite, created = Favorite.objects.get_or_create(user=user, product=product)
    if not created:
        favorite.delete()
        return Response({"status": "removed"})
    return Response({"status": "added"})
