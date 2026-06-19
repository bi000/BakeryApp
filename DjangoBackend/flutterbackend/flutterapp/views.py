from django.http import JsonResponse
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
from .serializer import UserSerializer,LoginSerializer
from .models import User
from rest_framework_simplejwt.views import TokenObtainPairView
class SignUp(APIView):
    def post(self,request):
        serializer=UserSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response({'message':'Success'},status=status.HTTP_201_CREATED)
        else:
            return Response({'message':'Failed',
                             'Error':serializer.errors
                             },status=status.HTTP_400_BAD_REQUEST)
    def get(self,request):
        user=User.objects.all()
        serializer=UserSerializer(user,many=True)
        return Response(serializer.data)
class Login(TokenObtainPairView):
    serializer_class=LoginSerializer#connecting serializer with serializer class
    