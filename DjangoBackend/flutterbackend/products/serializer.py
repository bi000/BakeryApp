from rest_framework import serializers
from  .models import ProductionBanner,MainCategory,SubCategory,Product,UserReview,subCategoryBanner,ProductVariant,Order,OrderItem,UserAddress
class ProductionSerializer(serializers.ModelSerializer):
    class Meta:
        model=ProductionBanner
        fields=['title','image','is_active']
    def get_image_url(self,obj):
        request=self.context.get('request')
        if obj.image:
            return request.build_absolute_uri(obj.sub_image.url)
        return None
#>>>>>>>> category nested serializer <<<<<<<<<<<<<<<<<<
class UserReviewSerializer(serializers.ModelSerializer):
    class Meta:
        model=UserReview
        fields='__all__'
class ProductVariantSerializer(serializers.ModelSerializer):
    class Meta:
        model=ProductVariant
        fields='__all__'
class ProductSerializer(serializers.ModelSerializer):
    # nested 
    #✔ serializer field must match how Django exposes the relation(very important)
    reviews=UserReviewSerializer(many=True,read_only=True)
    variants=ProductVariantSerializer(many=True,read_only=True)
    class Meta:
        model=Product
        fields=['id','title','description','initial_price','images','variants','reviews']

class SubCategoryBanner(serializers.ModelSerializer):
    class Meta:
        model=subCategoryBanner
        fields=['id','title','image']
    def get_image_url(self,obj):
        request=self.context.get('request')
        if obj.image:
            return request.build_absolute_uri(obj.sub_image.url)
        return None

class SubCategorySerializer(serializers.ModelSerializer):
    products=ProductSerializer(many=True,read_only=True)
    subimages=SubCategoryBanner(many=True, read_only=True)
    class Meta:
        model=SubCategory
        fields=['id','title','type','sub_image','products','subimages']
        
    def get_sub_image(self, obj):

        request = self.context.get('request')

        if obj.sub_image:
            return request.build_absolute_uri(obj.sub_image.url)

        return None

class MainCategorySerializer(serializers.ModelSerializer):
    subcategories=SubCategorySerializer(many=True,read_only=True)
    class Meta:
        model=MainCategory
        fields=['id','title','type','image','is_active','subcategories']

        #>>>>>>>>>>>>>>>>>>> order serializer <<<<<<<<<<<<<<<<<<<<
class OrderItemSerializer(serializers.ModelSerializer):
    class Meta:
        model=OrderItem
        fields = ['id','amount','quantity','product_name','image']
    def get_image_url(self,obj):
        request = self.context.get('request')
        if obj.image:
            return request.build_absolute_uri(obj.image.url)
        return None
class OrderSerializer(serializers.ModelSerializer):
    items = OrderItemSerializer(many=True, read_only=True)
    class Meta:
        model = Order
        fields = [
            'id',
            'order_id',
            'total_amount',
            'transaction_code',
            'status',
            'created_at',
            'items',
        ]
class UserAddressSerializer(serializers.ModelSerializer):
    class Meta:
        model=UserAddress
        fields='__all__'
        read_only_fields=['user']
    def validate(self,data):
        name =data.get('name')
        if not name:
            raise serializers.ValidationError('Name field is required')
        email = data.get('email')
        if email and '@' not in email:
            raise serializers.ValidationError('Invalid email format')
        phone = data.get('phone')
        if not phone:
            raise serializers.ValidationError('Phone field is required')
        if not phone.isdigit():
            raise serializers.ValidationError('Phone number must contain only digits')  
        country = data.get('country')
        if not country:
            raise serializers.ValidationError('Country field is required')
        city = data.get('city')
        if not city:
            raise serializers.ValidationError('City field is required')
        state = data.get('state')
        if not state:
            raise serializers.ValidationError('State field is required')
        return data   