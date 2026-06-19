from django.db import models
from .manager import UserManager
#django.contrib.auth is Django's built-in framework for 
# handling user authentication (verifying identity) and authorization (managing permissions).
#  It is included by default in the INSTALLED_APPS of most Django projects
from django.contrib.auth.models import AbstractUser # automatically hash the password and keep secure.
# Create your models here.
class User(AbstractUser):
    username=None
    full_name=models.CharField(max_length=255)
    email = models.EmailField(unique=True)
    phone=models.CharField(max_length=10,unique=True)
    USERNAME_FIELD='email'
    REQUIRED_FIELDS=['full_name','phone']
    objects=UserManager()# connecting to manager
    def __str__(self):
        
        return self.email
    