"""
Script to populate sample data into the database
Run with: python manage.py shell < sample_data.py
"""

from api.models import Category, Product, Customer, Subscription
from django.contrib.auth.models import User

# Create Categories
category_data = [
    {'name': 'cow', 'description': 'Fresh cow milk with high nutritional value'},
    {'name': 'buffalo', 'description': 'Creamy buffalo milk rich in fat content'},
    {'name': 'sheep', 'description': 'Nutritious sheep milk'},
]

categories = {}
for cat_data in category_data:
    cat, created = Category.objects.get_or_create(**cat_data)
    categories[cat.name] = cat
    print(f"{'Created' if created else 'Found'} category: {cat.get_name_display()}")

# Create Products
product_data = [
    {
        'name': 'Premium Cow Milk 1L',
        'category': categories['cow'],
        'quantity': '1L',
        'price': 50.00,
        'description': 'Pure fresh cow milk - 1 Litre',
        'stock': 100,
        'is_active': True
    },
    {
        'name': 'Premium Cow Milk 2L',
        'category': categories['cow'],
        'quantity': '2L',
        'price': 95.00,
        'description': 'Pure fresh cow milk - 2 Litre',
        'stock': 80,
        'is_active': True
    },
    {
        'name': 'Buffalo Milk 1L',
        'category': categories['buffalo'],
        'quantity': '1L',
        'price': 60.00,
        'description': 'Creamy buffalo milk - 1 Litre',
        'stock': 60,
        'is_active': True
    },
    {
        'name': 'Buffalo Milk 2L',
        'category': categories['buffalo'],
        'quantity': '2L',
        'price': 115.00,
        'description': 'Creamy buffalo milk - 2 Litre',
        'stock': 50,
        'is_active': True
    },
    {
        'name': 'Sheep Milk 500ml',
        'category': categories['sheep'],
        'quantity': '500ml',
        'price': 45.00,
        'description': 'Nutritious sheep milk - 500 ml',
        'stock': 40,
        'is_active': True
    },
]

for prod_data in product_data:
    prod, created = Product.objects.get_or_create(
        name=prod_data['name'],
        defaults=prod_data
    )
    print(f"{'Created' if created else 'Found'} product: {prod.name}")

# Create Sample Customers
customer_data = [
    {
        'name': 'Rajesh Kumar',
        'email': 'rajesh@example.com',
        'phone': '9876543210',
        'address': '123 Milk Street',
        'city': 'Mumbai',
        'postal_code': '400001'
    },
    {
        'name': 'Priya Singh',
        'email': 'priya@example.com',
        'phone': '9876543211',
        'address': '456 Dairy Lane',
        'city': 'Delhi',
        'postal_code': '110001'
    },
    {
        'name': 'Ravi Patel',
        'email': 'ravi@example.com',
        'phone': '9876543212',
        'address': '789 Fresh Road',
        'city': 'Bangalore',
        'postal_code': '560001'
    },
]

for cust_data in customer_data:
    cust, created = Customer.objects.get_or_create(
        email=cust_data['email'],
        defaults=cust_data
    )
    print(f"{'Created' if created else 'Found'} customer: {cust.name}")

# Create Sample Subscriptions
cow_1l = Product.objects.get(name='Premium Cow Milk 1L')
buffalo_2l = Product.objects.get(name='Buffalo Milk 2L')
sheep_500ml = Product.objects.get(name='Sheep Milk 500ml')

rajesh = Customer.objects.get(email='rajesh@example.com')
priya = Customer.objects.get(email='priya@example.com')
ravi = Customer.objects.get(email='ravi@example.com')

subscription_data = [
    {
        'customer': rajesh,
        'product': cow_1l,
        'frequency': 'weekly',
        'quantity_per_delivery': 2,
        'price': 100.00,
        'status': 'active'
    },
    {
        'customer': priya,
        'product': buffalo_2l,
        'frequency': 'monthly',
        'quantity_per_delivery': 1,
        'price': 460.00,
        'status': 'active'
    },
    {
        'customer': ravi,
        'product': sheep_500ml,
        'frequency': 'yearly',
        'quantity_per_delivery': 12,
        'price': 5000.00,
        'status': 'active'
    },
]

for sub_data in subscription_data:
    sub, created = Subscription.objects.get_or_create(
        customer=sub_data['customer'],
        product=sub_data['product'],
        defaults={
            'frequency': sub_data['frequency'],
            'quantity_per_delivery': sub_data['quantity_per_delivery'],
            'price': sub_data['price'],
            'status': sub_data['status']
        }
    )
    print(f"{'Created' if created else 'Found'} subscription: {sub}")

print("\n✓ Sample data initialization complete!")
