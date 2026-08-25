class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final double discount;
  final String image;
  final String category;
  final List<String> colors;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discount = 0,
    required this.image,
    required this.category,
    this.colors = const [],
  });

  double get discountedPrice => price * (1 - discount / 100);
}

// Dummy product catalog
final List<Product> dummyProducts = [
  Product(id: 1, name: 'Premium Sneakers', description: 'Comfortable running shoes with memory foam insole', price: 89.00, discount: 15, image: 'assets/images/items/1.png', category: 'Fashion', colors: ['Black', 'White']),
  Product(id: 2, name: 'Classic T-Shirt', description: '100% cotton breathable fabric tee', price: 29.00, discount: 0, image: 'assets/images/items/2.png', category: 'Fashion', colors: ['White', 'Navy', 'Red']),
  Product(id: 3, name: 'Denim Jacket', description: 'Vintage wash denim jacket with button closure', price: 65.00, discount: 20, image: 'assets/images/items/3.png', category: 'Fashion', colors: ['Blue', 'Black']),
  Product(id: 4, name: 'Wireless Earbuds', description: 'Active noise cancelling earbuds with 24h battery', price: 129.00, discount: 10, image: 'assets/images/items/4.png', category: 'Electronics', colors: ['White', 'Black']),
  Product(id: 5, name: 'Smart Watch', description: 'Fitness tracker with heart rate monitor', price: 199.00, discount: 25, image: 'assets/images/items/1.png', category: 'Electronics', colors: ['Black', 'Silver']),
  Product(id: 6, name: 'Backpack Pro', description: 'Water-resistant laptop backpack 30L', price: 55.00, discount: 0, image: 'assets/images/items/2.png', category: 'Accessories', colors: ['Black', 'Grey']),
  Product(id: 7, name: 'Sunglasses', description: 'UV400 polarized lenses classic frame', price: 45.00, discount: 30, image: 'assets/images/items/3.png', category: 'Accessories', colors: ['Black', 'Brown']),
  Product(id: 8, name: 'Running Shorts', description: 'Lightweight quick-dry athletic shorts', price: 25.00, discount: 0, image: 'assets/images/items/4.png', category: 'Fashion', colors: ['Black', 'Navy']),
  Product(id: 9, name: 'Face Serum', description: 'Vitamin C brightening face serum 30ml', price: 35.00, discount: 10, image: 'assets/images/items/1.png', category: 'Skincare', colors: []),
  Product(id: 10, name: 'Sunscreen SPF50', description: 'Broad spectrum UV protection lightweight', price: 18.00, discount: 0, image: 'assets/images/items/2.png', category: 'Skincare', colors: []),
];

class CartItem {
  final Product product;
  int quantity;
  final String selectedColor;

  CartItem({required this.product, this.quantity = 1, this.selectedColor = ''});

  double get totalPrice => product.discountedPrice * quantity;
}

// Dummy cart
final List<CartItem> dummyCart = [];

double get cartSubtotal => dummyCart.fold(0, (sum, item) => sum + item.totalPrice);
int get cartItemCount => dummyCart.fold(0, (sum, item) => sum + item.quantity);

void addToCart(Product product, {String? color}) {
  final existing = dummyCart.firstWhere((item) => item.product.id == product.id && item.selectedColor == (color ?? product.colors.first), orElse: () => CartItem(product: product, quantity: 0, selectedColor: color ?? product.colors.first));
  if (existing.quantity == 0) {
    dummyCart.add(CartItem(product: product, quantity: 1, selectedColor: color ?? product.colors.first));
  } else {
    existing.quantity++;
  }
}

void updateCartQty(int productId, int delta) {
  for (var item in dummyCart) {
    if (item.product.id == productId) {
      item.quantity += delta;
      if (item.quantity < 1) {
        dummyCart.remove(item);
      }
      break;
    }
  }
}

void removeCartItem(int productId) {
  dummyCart.removeWhere((item) => item.product.id == productId);
}

void clearCart() {
  dummyCart.clear();
}
