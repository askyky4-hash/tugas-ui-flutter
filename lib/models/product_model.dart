class Product {
  final String id;
  final String name;
  final double price;
  final double rating;
  final int sold;
  final String imageUrl;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.sold,
    required this.imageUrl,
    required this.category,
  });
}

// Data dummy produk
final List<Product> dummyProducts = [
  Product(
    id: '1',
    name: 'Earphone Bluetooth Pro',
    price: 150000,
    rating: 4.8,
    sold: 1200,
    imageUrl: 'https://picsum.photos/id/20/200/200',
    category: 'Elektronik',
  ),
  Product(
    id: '2',
    name: 'Kaos Polos Premium',
    price: 89000,
    rating: 4.5,
    sold: 800,
    imageUrl: 'https://picsum.photos/id/21/200/200',
    category: 'Fashion',
  ),
  Product(
    id: '3',
    name: 'Lampu LED Aesthetic',
    price: 220000,
    rating: 4.9,
    sold: 500,
    imageUrl: 'https://picsum.photos/id/22/200/200',
    category: 'Rumah',
  ),
  Product(
    id: '4',
    name: 'Masker Wajah Aloe',
    price: 45000,
    rating: 4.3,
    sold: 2000,
    imageUrl: 'https://picsum.photos/id/23/200/200',
    category: 'Beauty',
  ),
  Product(
    id: '5',
    name: 'Smartwatch Sporty',
    price: 450000,
    rating: 4.7,
    sold: 340,
    imageUrl: 'https://picsum.photos/id/24/200/200',
    category: 'Elektronik',
  ),
  Product(
    id: '6',
    name: 'Celana Jogger',
    price: 120000,
    rating: 4.6,
    sold: 620,
    imageUrl: 'https://picsum.photos/id/25/200/200',
    category: 'Fashion',
  ),
  Product(
    id: '7',
    name: 'Talenan Kayu Besar',
    price: 75000,
    rating: 4.4,
    sold: 900,
    imageUrl: 'https://picsum.photos/id/26/200/200',
    category: 'Rumah',
  ),
  Product(
    id: '8',
    name: 'Serum Vitamin C',
    price: 185000,
    rating: 4.8,
    sold: 1500,
    imageUrl: 'https://picsum.photos/id/27/200/200',
    category: 'Beauty',
  ),
];