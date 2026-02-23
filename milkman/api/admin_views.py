from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django.views.decorators.http import require_http_methods
from .models import Customer, Category, Product, Subscription


# ==================== Authentication Views ====================

def admin_login(request):
    """Admin login view"""
    if request.user.is_authenticated:
        return redirect('admin_dashboard')
    
    if request.method == 'POST':
        username = request.POST.get('username')
        password = request.POST.get('password')
        
        user = authenticate(request, username=username, password=password)
        
        if user is not None:
            if user.is_superuser or user.is_staff:
                login(request, user)
                messages.success(request, f'Welcome, {username}!')
                return redirect('admin_dashboard')
            else:
                messages.error(request, 'You do not have admin access.')
        else:
            messages.error(request, 'Invalid username or password.')
    
    return render(request, 'api/login.html')


def admin_logout(request):
    """Admin logout view"""
    if request.method == 'POST':
        logout(request)
        messages.success(request, 'You have been logged out.')
        return redirect('admin_login')
    return redirect('admin_dashboard')


# ==================== Dashboard Views ====================

@login_required(login_url='admin_login')
def admin_dashboard(request):
    """Admin dashboard view"""
    if not (request.user.is_superuser or request.user.is_staff):
        messages.error(request, 'You do not have access to this page.')
        return redirect('admin_login')
    
    context = {
        'customers_count': Customer.objects.count(),
        'categories_count': Category.objects.count(),
        'products_count': Product.objects.count(),
        'subscriptions_count': Subscription.objects.count(),
        'recent_customers': Customer.objects.all()[:5],
    }
    
    return render(request, 'api/dashboard.html', context)


# ==================== Customer Views ====================

@login_required(login_url='admin_login')
def customers_list(request):
    """List all customers"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    customers = Customer.objects.all()
    context = {'customers': customers}
    
    return render(request, 'api/customers_list.html', context)


@login_required(login_url='admin_login')
def customers_add(request):
    """Add new customer"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    if request.method == 'POST':
        try:
            customer = Customer.objects.create(
                name=request.POST.get('name'),
                email=request.POST.get('email'),
                phone=request.POST.get('phone'),
                address=request.POST.get('address'),
                city=request.POST.get('city'),
                postal_code=request.POST.get('postal_code'),
            )
            messages.success(request, f'Customer {customer.name} added successfully!')
            return redirect('customers_list')
        except Exception as e:
            messages.error(request, f'Error adding customer: {str(e)}')
    
    context = {}
    return render(request, 'api/customers_form.html', context)


@login_required(login_url='admin_login')
def customers_edit(request, pk):
    """Edit customer"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    customer = get_object_or_404(Customer, pk=pk)
    
    if request.method == 'POST':
        try:
            customer.name = request.POST.get('name')
            customer.email = request.POST.get('email')
            customer.phone = request.POST.get('phone')
            customer.address = request.POST.get('address')
            customer.city = request.POST.get('city')
            customer.postal_code = request.POST.get('postal_code')
            customer.save()
            
            messages.success(request, f'Customer {customer.name} updated successfully!')
            return redirect('customers_list')
        except Exception as e:
            messages.error(request, f'Error updating customer: {str(e)}')
    
    context = {
        'customer': customer,
        'form': {
            'name': customer.name,
            'email': customer.email,
            'phone': customer.phone,
            'address': customer.address,
            'city': customer.city,
            'postal_code': customer.postal_code,
        }
    }
    return render(request, 'api/customers_form.html', context)


@login_required(login_url='admin_login')
def customers_delete(request, pk):
    """Delete customer"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    customer = get_object_or_404(Customer, pk=pk)
    customer_name = customer.name
    customer.delete()
    
    messages.success(request, f'Customer {customer_name} deleted successfully!')
    return redirect('customers_list')


# ==================== Category Views ====================

@login_required(login_url='admin_login')
def categories_list(request):
    """List all categories"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    categories = Category.objects.all()
    context = {'categories': categories}
    
    return render(request, 'api/categories_list.html', context)


@login_required(login_url='admin_login')
def categories_add(request):
    """Add new category"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    if request.method == 'POST':
        try:
            category = Category.objects.create(
                name=request.POST.get('name'),
                description=request.POST.get('description', ''),
            )
            messages.success(request, f'Category {category.get_name_display()} added successfully!')
            return redirect('categories_list')
        except Exception as e:
            messages.error(request, f'Error adding category: {str(e)}')
    
    context = {}
    return render(request, 'api/categories_form.html', context)


@login_required(login_url='admin_login')
def categories_edit(request, pk):
    """Edit category"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    category = get_object_or_404(Category, pk=pk)
    
    if request.method == 'POST':
        try:
            category.name = request.POST.get('name')
            category.description = request.POST.get('description', '')
            category.save()
            
            messages.success(request, f'Category {category.get_name_display()} updated successfully!')
            return redirect('categories_list')
        except Exception as e:
            messages.error(request, f'Error updating category: {str(e)}')
    
    context = {
        'category': category,
        'form': {
            'name': category.name,
            'description': category.description,
        }
    }
    return render(request, 'api/categories_form.html', context)


@login_required(login_url='admin_login')
def categories_delete(request, pk):
    """Delete category"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    category = get_object_or_404(Category, pk=pk)
    category_name = category.get_name_display()
    category.delete()
    
    messages.success(request, f'Category {category_name} deleted successfully!')
    return redirect('categories_list')


# ==================== Product Views ====================

@login_required(login_url='admin_login')
def products_list(request):
    """List all products"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    products = Product.objects.all()
    context = {'products': products}
    
    return render(request, 'api/products_list.html', context)


@login_required(login_url='admin_login')
def products_add(request):
    """Add new product"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    if request.method == 'POST':
        try:
            category = Category.objects.get(pk=request.POST.get('category'))
            product = Product.objects.create(
                name=request.POST.get('name'),
                category=category,
                quantity=request.POST.get('quantity'),
                price=request.POST.get('price'),
                description=request.POST.get('description', ''),
                stock=request.POST.get('stock'),
                is_active=request.POST.get('is_active') == 'on',
            )
            messages.success(request, f'Product {product.name} added successfully!')
            return redirect('products_list')
        except Exception as e:
            messages.error(request, f'Error adding product: {str(e)}')
    
    categories = Category.objects.all()
    context = {'categories': categories}
    return render(request, 'api/products_form.html', context)


@login_required(login_url='admin_login')
def products_edit(request, pk):
    """Edit product"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    product = get_object_or_404(Product, pk=pk)
    
    if request.method == 'POST':
        try:
            category = Category.objects.get(pk=request.POST.get('category'))
            product.name = request.POST.get('name')
            product.category = category
            product.quantity = request.POST.get('quantity')
            product.price = request.POST.get('price')
            product.description = request.POST.get('description', '')
            product.stock = request.POST.get('stock')
            product.is_active = request.POST.get('is_active') == 'on'
            product.save()
            
            messages.success(request, f'Product {product.name} updated successfully!')
            return redirect('products_list')
        except Exception as e:
            messages.error(request, f'Error updating product: {str(e)}')
    
    categories = Category.objects.all()
    context = {
        'product': product,
        'categories': categories,
        'form': {
            'name': product.name,
            'category': product.category.id,
            'quantity': product.quantity,
            'price': product.price,
            'description': product.description,
            'stock': product.stock,
            'is_active': product.is_active,
        }
    }
    return render(request, 'api/products_form.html', context)


@login_required(login_url='admin_login')
def products_delete(request, pk):
    """Delete product"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    product = get_object_or_404(Product, pk=pk)
    product_name = product.name
    product.delete()
    
    messages.success(request, f'Product {product_name} deleted successfully!')
    return redirect('products_list')


# ==================== Subscription Views ====================

@login_required(login_url='admin_login')
def subscriptions_list(request):
    """List all subscriptions"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    subscriptions = Subscription.objects.all()
    context = {'subscriptions': subscriptions}
    
    return render(request, 'api/subscriptions_list.html', context)


@login_required(login_url='admin_login')
def subscriptions_add(request):
    """Add new subscription"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    if request.method == 'POST':
        try:
            customer = Customer.objects.get(pk=request.POST.get('customer'))
            product = Product.objects.get(pk=request.POST.get('product'))
            
            subscription = Subscription.objects.create(
                customer=customer,
                product=product,
                frequency=request.POST.get('frequency'),
                quantity_per_delivery=request.POST.get('quantity_per_delivery'),
                price=request.POST.get('price'),
                status=request.POST.get('status'),
            )
            messages.success(request, f'Subscription for {customer.name} added successfully!')
            return redirect('subscriptions_list')
        except Exception as e:
            messages.error(request, f'Error adding subscription: {str(e)}')
    
    customers = Customer.objects.all()
    products = Product.objects.filter(is_active=True)
    context = {'customers': customers, 'products': products}
    return render(request, 'api/subscriptions_form.html', context)


@login_required(login_url='admin_login')
def subscriptions_edit(request, pk):
    """Edit subscription"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    subscription = get_object_or_404(Subscription, pk=pk)
    
    if request.method == 'POST':
        try:
            customer = Customer.objects.get(pk=request.POST.get('customer'))
            product = Product.objects.get(pk=request.POST.get('product'))
            
            subscription.customer = customer
            subscription.product = product
            subscription.frequency = request.POST.get('frequency')
            subscription.quantity_per_delivery = request.POST.get('quantity_per_delivery')
            subscription.price = request.POST.get('price')
            subscription.status = request.POST.get('status')
            subscription.save()
            
            messages.success(request, f'Subscription updated successfully!')
            return redirect('subscriptions_list')
        except Exception as e:
            messages.error(request, f'Error updating subscription: {str(e)}')
    
    customers = Customer.objects.all()
    products = Product.objects.all()
    context = {
        'subscription': subscription,
        'customers': customers,
        'products': products,
        'form': {
            'customer': subscription.customer.id,
            'product': subscription.product.id,
            'frequency': subscription.frequency,
            'quantity_per_delivery': subscription.quantity_per_delivery,
            'price': subscription.price,
            'status': subscription.status,
        }
    }
    return render(request, 'api/subscriptions_form.html', context)


@login_required(login_url='admin_login')
def subscriptions_delete(request, pk):
    """Delete subscription"""
    if not (request.user.is_superuser or request.user.is_staff):
        return redirect('admin_login')
    
    subscription = get_object_or_404(Subscription, pk=pk)
    customer_name = subscription.customer.name
    subscription.delete()
    
    messages.success(request, f'Subscription for {customer_name} deleted successfully!')
    return redirect('subscriptions_list')
