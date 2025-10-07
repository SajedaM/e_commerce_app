import 'package:flutter/material.dart';
import 'package:e_commerce_app/Services/product_service.dart';
import 'package:e_commerce_app/Models/product.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:e_commerce_app/Views/Screens/main_app/favoritePage.dart';
import 'package:e_commerce_app/Services/FavoriteService.dart';
import 'package:e_commerce_app/Views/Screens/main_app/ProfilePage.dart';
import 'package:e_commerce_app/Views/Screens/main_app/DetailsPage.dart';

import 'package:e_commerce_app/utils/app_colors.dart';
import 'package:e_commerce_app/utils/app_assets.dart';

enum HomeNav { home, favorite, chat, profile }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> _favoriteProducts = [];
  bool _isLoading = false;
  HomeNav _selectedNav = HomeNav.home;
  final ProductService _productService = ProductService();

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    try {
      final loadedFavorites = await FavoriteService.getFavorites();
      if (mounted) {
        setState(() {
          _favoriteProducts = loadedFavorites;
        });
      }
    } catch (e) {
      // In a real app, use a proper logging service and show a user-friendly message (e.g., SnackBar)
      // print('Error loading favorites: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _toggleFavorite(Product product) async {
    final isFavoriteNow = _favoriteProducts.any((p) => p.id == product.id);

    setState(() {
      if (isFavoriteNow) {
        _favoriteProducts.removeWhere((p) => p.id == product.id);
      } else {
        _favoriteProducts.add(product);
      }
    });

    try {
      if (isFavoriteNow) {
        await FavoriteService.removeFavorite(product.id);
      } else {
        await FavoriteService.addFavorite(product);
      }
    } catch (e) {
      print('Error toggling favorite: $e');
      _loadFavorites();
    }
  }

  void _onBottomBarTapped(int index) async {
    final tappedNav = HomeNav.values[index];

    if (tappedNav == HomeNav.favorite) {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavoritePage()),
      );
      _loadFavorites();
    } else if (tappedNav == HomeNav.profile) {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfilePage()),
      );
    }

    if (mounted) {
      setState(() {
        _selectedNav = HomeNav.home;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': AppAssets.flashIcon, 'text': "Flash\nDeal"},
      {'icon': AppAssets.billIcon, 'text': "Bill"},
      {'icon': AppAssets.gameIcon, 'text': "Game"},
      {'icon': AppAssets.dailyIcon, 'text': "Daily\nGift"},
      {'icon': AppAssets.discoverIcon, 'text': "More"},
    ];
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(80),
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0,vertical: 16),
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              automaticallyImplyLeading:false,
              title: Container(
                //margin: const EdgeInsets.symmetric(horizontal: 0.0),
                child: TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.backgroundIcons,
                    hintText: "Search product",
                    hintStyle: const TextStyle(
                      fontSize: 18,
                      color: AppColors.secondaryTextColor,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SvgPicture.asset(
                        AppAssets.iconSearch, width: 20, height: 20,
                        colorFilter: const ColorFilter.mode(AppColors.secondaryTextColor, BlendMode.srcIn),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              actions: [
                Container(
                  //margin: const EdgeInsets.symmetric(horizontal: 0.0,vertical: 8),
                  decoration: const BoxDecoration(
                    color: AppColors.backgroundIcons,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset(
                      AppAssets.iconCart,
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                          AppColors.secondaryTextColor, BlendMode.srcIn),
                    ),
                  ),
                ),
                const SizedBox(width: 13),
                Container(
                  //margin: const EdgeInsets.symmetric(horizontal: 0.0,vertical: 8),
                  decoration: const BoxDecoration(
                    color: AppColors.backgroundIcons,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset(
                      AppAssets.iconBell,
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                          AppColors.secondaryTextColor, BlendMode.srcIn),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
              ],
            ),),),

        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.bannerColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "A Summer Surprise",
                        style: TextStyle(fontSize: 15, color:AppColors.white),
                      ),
                      Text(
                        "Cashback 20%",
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color:AppColors.white),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 110,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: categories.map((category) {
                      final icon = category['icon'];
                      final text = category['text'] as String;

                      return Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: AppColors.lightPrimaryBackground,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child:SvgPicture.asset(
                              icon as String,
                              width: 20,
                              height: 20,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            child: Text(text,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.secondaryTextColor,
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),

              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal:16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Special for you',
                      style: TextStyle(
                        color:AppColors.blackColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    TextButton(
                      onPressed: (){},
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.secondaryTextColor,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                      ),
                      child: const Text("See More",
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.secondaryTextColor
                      ),),

                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 16.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          alignment: Alignment.bottomLeft,
                          children: [
                            Image.asset(
                              AppAssets.imageBanner2,
                              width: 250,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                            Container(
                              width: 250, height: 120,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                    end:Alignment.bottomCenter,
                                    colors:[
                                      Colors.black.withOpacity(0.4),
                                      Colors.transparent,
                                    ], ),
                              ),
                            ),
                            Padding(
                                padding:const EdgeInsets.all(12),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const[
                                  Text('Smartphone',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),),
                                  SizedBox(height: 4),
                                  Text('18 Brands',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 13,
                                  ),),
                                ],
                              ),
                      ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 16.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          alignment: Alignment.bottomLeft,
                          children: [
                            Image.asset(
                              AppAssets.imageBanner3,
                              width: 250,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                            Container(
                              width: 250, height: 120,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.4),
                                      Colors.transparent,
                                    ]),
                                
                              ),
                              
                            ),
                            Padding(
                                padding: const 
                            EdgeInsets.all(12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const[
                                Text('Fashion',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),),
                                SizedBox(height: 4),
                                Text('24 Brands',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 13,
                                  ),),
                              ],
                            ),)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal:16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Populer Products',
                      style: TextStyle(
                        color:AppColors.blackColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    TextButton(
                      onPressed: (){},
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.secondaryTextColor,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                      ),
                      child: const Text("See More",
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.secondaryTextColor
                      ),),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              FutureBuilder<List<Product>>(
                future: _productService.fetchProducts(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (snapshot.hasData && snapshot.data != null) {
                    final products = snapshot.data!;
                    return SizedBox(
                      height: 300,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        // Add padding to the ListView itself for better spacing
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          final isFavorite =
                          _favoriteProducts.any((p) => p.id == product.id);

                          return _ProductCard(
                            product: product,
                            isFavorite: isFavorite,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailsPage(product: product),
                                ),
                              ).then((_) => _loadFavorites());
                            },
                            onToggleFavorite: _toggleFavorite,
                          );
                        },
                      ),
                    );
                  } else {
                    return const Center(child: Text('No products available.'));
                  }
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedNav.index,
          type: BottomNavigationBarType.fixed,
          onTap: _onBottomBarTapped,
          items: [
            _buildNavBarItem(HomeNav.home, AppAssets.iconShop),
            _buildNavBarItem(HomeNav.favorite, AppAssets.iconHeart),
            _buildNavBarItem(HomeNav.chat, AppAssets.iconChatBubble),
            _buildNavBarItem(HomeNav.profile, AppAssets.iconUser),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavBarItem(HomeNav nav, String iconPath) {
    final isSelected = _selectedNav == nav;
    return BottomNavigationBarItem(
        icon: SvgPicture.asset(
          iconPath,
          colorFilter: ColorFilter.mode(
              isSelected ? AppColors.CategoryColor : Colors.grey, BlendMode.srcIn),
        ),
        label: "");
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onTap;
  final void Function(Product) onToggleFavorite;

  const _ProductCard({
    required this.product,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: AppColors.backgroundIcons,
                borderRadius: BorderRadius.circular(20),
              ),
              child: AspectRatio(
                aspectRatio: 1.0,
                child: Image.network(
                  product.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: Text(
                product.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.black),
              ),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$${product.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 30, // Reduced IconButton size
                    width: 30,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : AppColors.secondaryTextColor,
                        size: 20,
                      ),
                      onPressed: () => onToggleFavorite(product),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

