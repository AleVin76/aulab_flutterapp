import '../models/product.dart';

// Immagini di esempio fornite da dummyjson.com
const _base = 'https://cdn.dummyjson.com/product-images/groceries';

/// Lista di prodotti di esempio (nome, prezzo, immagine).
const List<Product> products = [
  Product(name: 'Mela', price: 1.99, imageUrl: '$_base/apple/thumbnail.webp'),
  Product(name: 'Bistecca di manzo', price: 12.99, imageUrl: '$_base/beef-steak/thumbnail.webp'),
  Product(name: 'Cibo per gatti', price: 8.99, imageUrl: '$_base/cat-food/thumbnail.webp'),
  Product(name: 'Petto di pollo', price: 9.99, imageUrl: '$_base/chicken-meat/thumbnail.webp'),
  Product(name: 'Olio da cucina', price: 4.99, imageUrl: '$_base/cooking-oil/thumbnail.webp'),
  Product(name: 'Cetriolo', price: 1.49, imageUrl: '$_base/cucumber/thumbnail.webp'),
  Product(name: 'Cibo per cani', price: 10.99, imageUrl: '$_base/dog-food/thumbnail.webp'),
  Product(name: 'Uova', price: 2.99, imageUrl: '$_base/eggs/thumbnail.webp'),
  Product(name: 'Trancio di pesce', price: 14.99, imageUrl: '$_base/fish-steak/thumbnail.webp'),
  Product(name: 'Peperone verde', price: 1.29, imageUrl: '$_base/green-bell-pepper/thumbnail.webp'),
  Product(name: 'Peperoncino verde', price: 0.99, imageUrl: '$_base/green-chili-pepper/thumbnail.webp'),
  Product(name: 'Barattolo di miele', price: 6.99, imageUrl: '$_base/honey-jar/thumbnail.webp'),
];
