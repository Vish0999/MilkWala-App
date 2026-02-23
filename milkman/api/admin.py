from django.contrib import admin
from .models import Admin, Customer, Category, Product, Subscription

@admin.register(Admin)
class AdminAdmin(admin.ModelAdmin):
    list_display = ('user', 'phone', 'created_at')
    search_fields = ('user__username', 'user__email')
    readonly_fields = ('created_at', 'updated_at')

@admin.register(Customer)
class CustomerAdmin(admin.ModelAdmin):
    list_display = ('name', 'email', 'phone', 'city', 'created_at')
    search_fields = ('name', 'email', 'phone')
    list_filter = ('city', 'created_at')
    readonly_fields = ('created_at', 'updated_at')

@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ('get_name_display', 'created_at')
    search_fields = ('name',)
    readonly_fields = ('created_at', 'updated_at')

@admin.register(Product)
class ProductAdmin(admin.ModelAdmin):
    list_display = ('name', 'category', 'quantity', 'price', 'stock', 'is_active')
    search_fields = ('name', 'category__name')
    list_filter = ('category', 'quantity', 'is_active', 'created_at')
    readonly_fields = ('created_at', 'updated_at')

@admin.register(Subscription)
class SubscriptionAdmin(admin.ModelAdmin):
    list_display = ('customer', 'product', 'frequency', 'status', 'start_date')
    search_fields = ('customer__name', 'product__name')
    list_filter = ('frequency', 'status', 'created_at')
    readonly_fields = ('created_at', 'updated_at', 'start_date')
