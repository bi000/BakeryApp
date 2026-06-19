from rest_framework import serializers
from django.contrib.auth import get_user_model
from django.contrib.auth import authenticate
from rest_framework_simplejwt.serializers import TokenObtainPairSerializer
#get user model
User = get_user_model()


class UserSerializer(serializers.ModelSerializer):
    confirm_password = serializers.CharField(
        write_only=True,
        required=True,  
            )

    class Meta:
        model = User
        fields = ['id','full_name', 'email', 'phone', 'password', 'confirm_password']
        #allows field to be modified
        extra_kwargs = {
            'password': {
                'write_only': True,#allow password to be hidden
                'style': {'input_type': 'password'}
            }
        }

    def validate(self, data):
        password = data.get('password')#safer to get password using get()
        confirm_pass = data.get('confirm_password')

        # Check if both fields are present
        if not password or not confirm_pass:
            raise serializers.ValidationError({
                'confirm_pass': 'Both password and confirm password are required.'
            })

        # Passwords must match
        if password != confirm_pass:
            raise serializers.ValidationError({
                'confirm_pass': 'Passwords do not match.'
            })

        # Password length validation
        if len(password) < 8:
            raise serializers.ValidationError({
                'password': 'Password must be at least 8 characters long.'
            })

        # Optional: Add more password strength rules
        if not any(char.isdigit() for char in password):
            raise serializers.ValidationError({
                'password': 'Password must contain at least one number.'
            })

        if not any(char.isalpha() for char in password):
            raise serializers.ValidationError({
                'password': 'Password must contain at least one letter.'
            })

        return data

    def create(self, validated_data):
        # Remove confirm_pass before creating user
        validated_data.pop('confirm_password', None)

        # Use create_user() so password gets properly hashed
        user = User.objects.create_user(
            full_name=validated_data['full_name'],
            email=validated_data['email'],
            phone=validated_data['phone'],
            password=validated_data['password']
        )
        return user
class LoginSerializer(TokenObtainPairSerializer):
    username_field='email'#setting username field
    def validate(self, attrs):
        email=attrs.get('email')
        password=attrs.get('password')
        #basic validation
        if not email or not password:
            raise serializers.ValidationError('Email and Password are required')
        #authencate user
        #Simple JWt handles authentication
        data= super().validate(attrs)
        #adding custom response
        #returns email and full with token
        user=self.user
        data['email']=user.email
        data['full_name']=user.full_name
        data['message']='success'
        return data