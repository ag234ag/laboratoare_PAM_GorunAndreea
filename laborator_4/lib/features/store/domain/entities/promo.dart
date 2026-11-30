class Promo {
  const Promo({
    required this.label,
    required this.title,
    required this.imageUrl,
  });

  final String label;
  final String title;
  final String imageUrl;
}

class CategoryPromo {
  const CategoryPromo({
    required this.id,
    required this.category,
    required this.title,
    required this.imageUrl,
  });

  final String id;
  final String category;
  final String title;
  final String imageUrl;
}
