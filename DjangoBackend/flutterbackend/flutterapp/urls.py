from django.urls import path
from .views import SignUp,Login
from rest_framework_simplejwt.views import TokenRefreshView
urlpatterns = [
    path('signup/',SignUp.as_view(),name='signup'),
    path('login/',Login.as_view()),
    path('token/refresh/',TokenRefreshView.as_view())
]