from django.db import models
from django.conf import settings
from django.core.validators import MinValueValidator,MaxValueValidator
import uuid
# Create your models here.
class ProductionBanner(models.Model):
    title=models.CharField(max_length=20,default='banner',null=False)
    image=models.ImageField(upload_to='Banners/')
    is_active=models.BooleanField(default=True)
    #>>>>>>>> Main Category <<<<<<<<<<<<<<<<<
class MainCategory(models.Model):
    title=models.CharField(max_length=15,default='no title')
    image=models.ImageField(upload_to='CakeMainCategory/')
    type=models.CharField(max_length=15,default='no type')
    is_active=models.BooleanField(default=True)
    def __str__(self):
        return self.title
    #>>>>>>>>>> Sub Category <<<<<<<<<<<<
class SubCategory(models.Model):
    title=models.CharField(max_length=15,default='no title')
    type=models.CharField(max_length=15,default='no Type')
    sub_image=models.ImageField(upload_to='CakeMainCategory/CakeSubCategory/')
    #Foreign Relationship
    main_category=models.ForeignKey(MainCategory,on_delete=models.CASCADE,related_name='subcategories')
    def __str__(self):
        return self.title
    #>>>>>>>>>>>>>> sub category banner >>>>>>>>>>>>
class subCategoryBanner(models.Model):
    title=models.CharField(max_length=15)
    image=models.ImageField(upload_to='CakeMainCategory/CakeSubCategory/SubBanner/')
    sub_banner= models.ForeignKey(SubCategory,on_delete=models.CASCADE,related_name='subimages')
    def __str__(self):
        return self.title
    #>>>>>>>>>>>>> Product Model <<<<<<<<<<<<<<<<<<<<<<<
class Product(models.Model):
    sub_category=models.ForeignKey(SubCategory,on_delete=models.CASCADE,related_name='products')
    title=models.CharField(max_length=15,default='no title')
    description=models.TextField()
    initial_price=models.DecimalField(max_digits=10,decimal_places=2)
    images=models.ImageField(upload_to='CakeMainCategory/CakeProduct/')
    created_at=models.DateTimeField(auto_now_add=True)
    def __str__(self):
        return self.title
    #>>>>>>>>>> product varient <<<<<<<<<<<<<<<
class ProductVariant(models.Model):
    product=models.ForeignKey(Product,on_delete=models.CASCADE,related_name='variants')
    weight=models.CharField(max_length=20)
    size=models.CharField(max_length=20)
    price=models.DecimalField(default=0.0, max_digits=10,decimal_places=2)
    stock=models.PositiveIntegerField(default=0)
    is_available=models.BooleanField(default=True)
    created_at= models.DateTimeField(auto_now_add=True)
    def __str__(self):
        return self.weight
    #>>>>>>>>>>>> User review <<<<<<<<<<<<<<<<<<<<
class UserReview(models.Model):
    user=models.ForeignKey(settings.AUTH_USER_MODEL,on_delete=models.CASCADE,related_name='users')
    product=models.ForeignKey(Product,on_delete=models.CASCADE,related_name='reviews')
    rating = models.IntegerField(
        validators=[
            MinValueValidator(1),
            MaxValueValidator(5)
        ]
    )
    comment=models.TextField()
    created_at=models.DateTimeField(auto_now_add=True)
    def __str__(self):
        
        return self.comment
    #>>>>>>>>>>>> Payment <<<<<<<<<<<<<<<<<<<<
import uuid

def generate_order_id():
    return f"ORD-{uuid.uuid4().hex[:10].upper()}"
class Order(models.Model):
        # Payment status choices
        STATUS_CHOICES = [
            ('PENDING', 'Pending'),
            ('COMPLETED', 'Completed'),
            ('FAILED', 'Failed'),
        ]
        user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE)
        transaction_code = models.CharField(max_length=100, blank=True, null=True)
        total_amount = models.DecimalField(max_digits=10, decimal_places=2)
        status= models.CharField(max_length=20,choices=STATUS_CHOICES,default='PENDING')
        order_id=models.CharField(max_length=50, unique=True, default=generate_order_id)
        created_at = models.DateTimeField(auto_now_add=True)
        updated_at = models.DateTimeField(auto_now=True)
        # conditional unique costraint
        # It directly applys to the database
        class Meta:
             constraints=[
                  models.UniqueConstraint(
                    #    user field should be unique
                       fields=['user'],
                    #    condition apply  rule  for field
                    #  meaning apply uniqueness rule when condition is PENDING 
                    # that means user field will be unique if status is pending
                       condition=models.Q(status='PENDING'),
                       name='unique_pending_order_per_user'
                  )
             ]
        def __str__(self):    
            
            return f"Payment {self.order_id} - {self.status}"
class OrderItem(models.Model):
            order = models.ForeignKey(Order,on_delete=models.CASCADE,related_name='items')
            id = models.AutoField(primary_key=True)
            amount = models.DecimalField(max_digits=10, decimal_places=2)
            quantity= models.PositiveIntegerField(default=1)
            product_name = models.CharField(max_length=100)
            image = models.ImageField(upload_to='cartImg/', null=True, blank=True)
            def __str__(self):
                return f"{self.product_name} (x{self.quantity})"

class UserAddress(models.Model):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name='addresses')
    name = models.CharField(max_length=20)
    email = models.CharField(max_length=30, blank=True, null=True)
    phone = models.CharField(max_length=100)
    country = models.CharField(max_length=100)
    city = models.CharField(max_length=20)
    state = models.CharField(max_length=100)
    payment_method = models.CharField(max_length=20)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    class Meta:
         constraints=[
              models.UniqueConstraint(
                     fields=['user','payment_method'],
                     condition=models.Q(payment_method='Esewa') | models.Q(payment_method='Khalti'),
                     name='unique_esewa_address_per_user'
              )
         ]
    def __str__(self):
        return f"{self.name}, {self.email}, {self.phone}"

