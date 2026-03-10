import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildHeader(context),
                const SizedBox(height: 24),
                Text(
                  'Hey Halal, Good Afternoon!',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 18,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 24),
                _buildSearchBar(),
                const SizedBox(height: 32),
                _buildSectionHeader(context, 'All Categories', () {}),
                const SizedBox(height: 16),
                _buildCategoriesList(),
                const SizedBox(height: 32),
                _buildSectionHeader(context, 'Open Restaurants', () {}),
                const SizedBox(height: 16),
                _buildRestaurantsList(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          backgroundColor: AppColors.background,
          child: IconButton(
            icon: const Icon(Icons.menu, color: AppColors.textDark),
            onPressed: () {},
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DELIVER TO',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            Row(
              children: [
                Text(
                  'Halal Lab office',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textGray,
                    fontSize: 14,
                  ),
                ),
                const Icon(Icons.arrow_drop_down, color: AppColors.textGray),
              ],
            ),
          ],
        ),
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                color: AppColors.white,
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  '2',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.searchBarBg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          icon: Icon(Icons.search, color: AppColors.iconGray),
          hintText: 'Search dishes, restaurants',
          hintStyle: TextStyle(color: AppColors.iconGray),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    VoidCallback onSeeAll,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextButton(
          onPressed: onSeeAll,
          child: Row(
            children: [
              Text(
                'See All',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.textGray),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textGray,
                size: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesList() {
    final categories = [
      {'name': 'All', 'image': ''},
      {'name': 'Hot Dog', 'image': ''},
      {'name': 'Burger', 'image': ''},
      {'name': 'Pizza', 'image': ''},
    ];

    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        clipBehavior: Clip.none,
        itemBuilder: (context, index) {
          final isSelected = index == 0;
          return Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.orangeLight : AppColors.white,
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.cardGray.withValues(alpha: 0.5),
                ),
                const SizedBox(width: 8),
                Text(
                  categories[index]['name']!,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(width: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRestaurantsList() {
    return Column(
      children: [
        _buildRestaurantCard(
          context: null,
          name: 'Rose Garden Restaurant',
          categories: 'Burger - Chicken - Riche - Wings',
          rating: 4.7,
          shipping: 'Free',
          time: '20 min',
        ),
        const SizedBox(height: 32),
        _buildRestaurantCard(
          context: null,
          name: 'Pansi Restaurant',
          categories: 'Pizza - Pasta - Italian',
          rating: 4.5,
          shipping: '\$2.00',
          time: '15 min',
        ),
      ],
    );
  }

  Widget _buildRestaurantCard({
    required dynamic context,
    required String name,
    required String categories,
    required double rating,
    required String shipping,
    required String time,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.cardGray.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          name,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          categories,
          style: const TextStyle(color: AppColors.textGray, fontSize: 14),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.star_outline, color: AppColors.primary, size: 20),
            const SizedBox(width: 4),
            Text(
              rating.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(width: 24),
            const Icon(
              Icons.delivery_dining,
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: 4),
            Text(shipping, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 24),
            const Icon(Icons.access_time, color: AppColors.primary, size: 20),
            const SizedBox(width: 4),
            Text(time, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ],
    );
  }
}
