import 'package:flutter/material.dart';
import 'package:nestafar/ui/utils/app_colors.dart';

import '../../models/menu_item.dart';

class MenuItemTile extends StatelessWidget {
  final MenuItem item;
  final VoidCallback onAdd;
  final VoidCallback? onRemove;
  final int quantity;

  const MenuItemTile({
    super.key,
    required this.item,
    required this.onAdd,
    this.onRemove,
    this.quantity = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        height: 50,
        width: 50,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Image.network(
            item.imageUrl,
            fit: BoxFit.fill,
          ),
        ),
      ),
      title: Text(item.name),
      subtitle: Text(item.description),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('₹${item.price.toStringAsFixed(2)}'),
          SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (quantity > 0) SizedBox(width: 6),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: onAdd,
                      child: Icon(
                        Icons.add,
                        size: 16,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    if (quantity > 0) ...[
                      SizedBox(width: 8),
                      Text(
                        quantity.toString(),
                        style: TextStyle(color: AppColors.whiteColor),
                      ),
                      if (quantity > 0) ...[
                        SizedBox(width: 8),
                        GestureDetector(
                          onTap: onRemove,
                          child: Icon(
                            Icons.remove,
                            size: 16,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ]
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
