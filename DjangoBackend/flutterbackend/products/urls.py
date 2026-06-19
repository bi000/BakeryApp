from django.urls import path
from .views import BannerView,CategoryView,CreateOrderView,CreateUserAddressView, EsewaFailureView, EsewaSuccessView, paymentVerificationView
urlpatterns=[
    path('banner/',BannerView.as_view()),
    path('category/',CategoryView.as_view()),
    path('createOrder/', CreateOrderView.as_view(), name='create_order'),
    path('createUserAddress/', CreateUserAddressView.as_view(), name='create_user_address'),
    path('verifyPayment/', paymentVerificationView.as_view(), name='verify_payment'),
    path('esewa/success/', EsewaSuccessView.as_view(), name='esewa_success'),
    path('esewa/failure/', EsewaFailureView.as_view(), name='esewa_failure'),
]