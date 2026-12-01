import 'package:material_ui/material_ui.dart';
import '../models/product.dart';
import '../pages/product_detail_page.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minVerticalPadding: 8,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          product.imagePath,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
          semanticLabel: product.name,
        ),
      ),
      title: Text(product.name),
      subtitle: Text('₱${product.price.toStringAsFixed(2)}'),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailPage(product: product),
        ),
      ),
    );
  }
}