class Order {
  final Customer customer;
  final Product product;
  final String userId;
  final String date;
  final double amount;
  final String status;

  Order({
    required this.customer,
    required this.product,
    required this.userId,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class Customer {
  final String name;
  final String avatarUrl;
  Customer({required this.name, required this.avatarUrl});
}

class Product {
  final String name;
  final String imageUrl;
  Product({required this.name, required this.imageUrl});
}