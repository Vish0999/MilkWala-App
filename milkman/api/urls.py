from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import AdminViewSet, CustomerViewSet, CategoryViewSet, ProductViewSet, SubscriptionViewSet
from .admin_views import (
    admin_login, admin_logout, admin_dashboard,
    customers_list, customers_add, customers_edit, customers_delete,
    categories_list, categories_add, categories_edit, categories_delete,
    products_list, products_add, products_edit, products_delete,
    subscriptions_list, subscriptions_add, subscriptions_edit, subscriptions_delete,
)

# REST API Router
router = DefaultRouter()
router.register(r'api-admin', AdminViewSet, basename='api_admin')
router.register(r'api-customer', CustomerViewSet, basename='api_customer')
router.register(r'api-category', CategoryViewSet, basename='api_category')
router.register(r'api-product', ProductViewSet, basename='api_product')
router.register(r'api-subscription', SubscriptionViewSet, basename='api_subscription')

# Admin Panel URLs
admin_panel_patterns = [
    # Authentication
    path('login/', admin_login, name='admin_login'),
    path('logout/', admin_logout, name='admin_logout'),
    
    # Dashboard
    path('dashboard/', admin_dashboard, name='admin_dashboard'),
    
    # Customers
    path('customers/', customers_list, name='customers_list'),
    path('customers/add/', customers_add, name='customers_add'),
    path('customers/<int:pk>/edit/', customers_edit, name='customers_edit'),
    path('customers/<int:pk>/delete/', customers_delete, name='customers_delete'),
    
    # Categories
    path('categories/', categories_list, name='categories_list'),
    path('categories/add/', categories_add, name='categories_add'),
    path('categories/<int:pk>/edit/', categories_edit, name='categories_edit'),
    path('categories/<int:pk>/delete/', categories_delete, name='categories_delete'),
    
    # Products
    path('products/', products_list, name='products_list'),
    path('products/add/', products_add, name='products_add'),
    path('products/<int:pk>/edit/', products_edit, name='products_edit'),
    path('products/<int:pk>/delete/', products_delete, name='products_delete'),
    
    # Subscriptions
    path('subscriptions/', subscriptions_list, name='subscriptions_list'),
    path('subscriptions/add/', subscriptions_add, name='subscriptions_add'),
    path('subscriptions/<int:pk>/edit/', subscriptions_edit, name='subscriptions_edit'),
    path('subscriptions/<int:pk>/delete/', subscriptions_delete, name='subscriptions_delete'),
]

urlpatterns = [
    # REST API endpoints
    path('api/', include(router.urls)),
    
    # Admin panel routes
    path('admin-panel/', include(admin_panel_patterns)),
]
