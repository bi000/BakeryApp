from django.contrib.auth.models import BaseUserManager


class UserManager(BaseUserManager):

    #  Create normal user
    def create_user(self, full_name, email, phone, password=None):

        #  Email is required
        if not email:
            raise ValueError('User must have an email address')

        #  Phone is required
        if not phone:
            raise ValueError('User must have a phone number')

        #  Create user instance (NO COMMA HERE)
        user = self.model(
            email=self.normalize_email(email),  # normalize email format
            full_name=full_name,
            phone=phone,
        )

        #  Set hashed password
        user.set_password(password)

        #  Save to database
        user.save(using=self._db)

        return user


    #  Create admin/superuser
    def create_superuser(self, full_name, email, phone, password=None):

        #  reuse create_user logic
        user = self.create_user(
            full_name=full_name,
            email=email,
            phone=phone,
            password=password
        )

        #  admin permissions
        user.is_staff = True
        user.is_superuser = True

        #  save again
        user.save(using=self._db)

        return user