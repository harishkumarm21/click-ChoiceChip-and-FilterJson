class HomeData {
  final List<Items> items;

  HomeData({required this.items});

  factory HomeData.fromJson(Map<String, dynamic> json) {
    return HomeData(
      items: (json['items'] as List)
          .map((v) => Items.fromJson(v))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((v) => v.toJson()).toList(),
    };
  }
}

class Items {
  final int id;
  final String image;
  final String title;
  final String category;
  final String description;

  Items({
    required this.id,
    required this.image,
    required this.title,
    required this.category,
    required this.description,
  });

  factory Items.fromJson(Map<String, dynamic> json) {
    return Items(
      id: json['id'],
      image: json['image'],
      title: json['title'],
      category: json['category'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'category': category,
      'description': description,
    };
  }
}
