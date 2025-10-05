import 'package:equatable/equatable.dart';

import 'menu_item.dart';

class Restaurant extends Equatable {
  final String id;
  final String name;
  final String imageUrl;

  final String address;
  final double rating;
  final List<MenuItem> menu;

  const Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.address,
    required this.rating,
    required this.menu,
  });

  @override
  List<Object?> get props => [id, name];
}
