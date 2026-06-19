from django.contrib import admin
from .models import ProductionBanner,MainCategory,SubCategory,Product,UserReview,subCategoryBanner,ProductVariant
# Register your models here.
admin.site.register(ProductionBanner)
admin.site.register(MainCategory)
admin.site.register(SubCategory)
admin.site.register(Product)
admin.site.register(UserReview)
admin.site.register(subCategoryBanner)
admin.site.register(ProductVariant)
