"""
API Testing Script
This script demonstrates how to use the Milkman API endpoints
"""

import requests
import json

BASE_URL = "http://localhost:8000/api"

def print_section(title):
    print(f"\n{'='*60}")
    print(f"  {title}")
    print(f"{'='*60}\n")

# Test 1: Get all categories
print_section("1. RETRIEVE CATEGORIES")
try:
    response = requests.get(f"{BASE_URL}/category/")
    print(f"Status: {response.status_code}")
    print(json.dumps(response.json(), indent=2))
except Exception as e:
    print(f"Error: {e}")

# Test 2: Get all products
print_section("2. RETRIEVE PRODUCTS")
try:
    response = requests.get(f"{BASE_URL}/product/")
    print(f"Status: {response.status_code}")
    print(json.dumps(response.json(), indent=2))
except Exception as e:
    print(f"Error: {e}")

# Test 3: Get active products only
print_section("3. GET ACTIVE PRODUCTS")
try:
    response = requests.get(f"{BASE_URL}/product/active/")
    print(f"Status: {response.status_code}")
    print(json.dumps(response.json(), indent=2))
except Exception as e:
    print(f"Error: {e}")

# Test 4: Get all customers
print_section("4. RETRIEVE CUSTOMERS")
try:
    response = requests.get(f"{BASE_URL}/customer/")
    print(f"Status: {response.status_code}")
    print(json.dumps(response.json(), indent=2))
except Exception as e:
    print(f"Error: {e}")

# Test 5: Get all subscriptions
print_section("5. RETRIEVE SUBSCRIPTIONS")
try:
    response = requests.get(f"{BASE_URL}/subscription/")
    print(f"Status: {response.status_code}")
    print(json.dumps(response.json(), indent=2))
except Exception as e:
    print(f"Error: {e}")

# Test 6: Get active subscriptions
print_section("6. GET ACTIVE SUBSCRIPTIONS")
try:
    response = requests.get(f"{BASE_URL}/subscription/active/")
    print(f"Status: {response.status_code}")
    print(json.dumps(response.json(), indent=2))
except Exception as e:
    print(f"Error: {e}")

# Test 7: Create a new customer (POST example)
print_section("7. CREATE NEW CUSTOMER")
new_customer = {
    "name": "Ananya Sharma",
    "email": "ananya@example.com",
    "phone": "9876543213",
    "address": "321 Health Road",
    "city": "Pune",
    "postal_code": "411001"
}
try:
    response = requests.post(f"{BASE_URL}/customer/", json=new_customer)
    print(f"Status: {response.status_code}")
    print(json.dumps(response.json(), indent=2))
except Exception as e:
    print(f"Error: {e}")

print("\n" + "="*60)
print("  Testing Complete!")
print("="*60)
print("\nNote: Run this script after starting the Django development server:")
print("  cd d:\\ECOM-TRAE\\MilkWala\\milkman")
print("  python manage.py runserver")
print("\nThen in another terminal, install requests and run this script:")
print("  pip install requests")
print("  python api_test.py")
