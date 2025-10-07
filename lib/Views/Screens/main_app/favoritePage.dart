import 'package:e_commerce_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/Services/FavoriteService.dart';
import 'package:e_commerce_app/Models/product.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../utils/app_colors.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  Future<List<Product>>? _favoritesFuture;

  @override
  void initState() {
    super.initState();
    _loadFavoriteProducts();
  }

  void _loadFavoriteProducts() async {
    final favoriteProducts = await FavoriteService.getFavorites();

    if (mounted) {
      setState(() {
        _favoritesFuture = Future.value(favoriteProducts);
      });
    }
  }

  void _removeAndRefresh(int productId) async {
    await FavoriteService.removeFavorite(productId);

    _loadFavoriteProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites',
        style: TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.bold,
        ),),
        leading: IconButton(
          icon: SvgPicture.asset(AppAssets.arrowBackIcon, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: const Color(0xff4b3298),
      ),
      body: FutureBuilder<List<Product>>(
        future: _favoritesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('You have no favorite products yet!'));
          }

          final favoriteProducts = snapshot.data!;

          return ListView.builder(
            itemCount: favoriteProducts.length,
            itemBuilder: (context, index) {
              final product = favoriteProducts[index];
              return Card(
                elevation: 1,
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                child: ListTile(
                  leading: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Image.network(product.image, width: 50, height: 50, fit: BoxFit.contain),
                  ),
                  title: Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                  subtitle: Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold),
                  ),
                  trailing:IconButton(
                    onPressed: (){_removeAndRefresh(product.id);},
                    icon: SvgPicture.asset(AppAssets.deleteIcon,
                      colorFilter: const ColorFilter.mode(
                          AppColors.primaryColor, BlendMode.srcIn),),

                  ),
              ));
            },
          );
        },
      ),
    );
  }
}