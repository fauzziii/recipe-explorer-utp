import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../models/meal.dart';
import '../services/favorite_service.dart';

class DetailScreen extends StatefulWidget {
  final Meal meal;

  const DetailScreen({super.key, required this.meal});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final FavoriteService _favService = FavoriteService();
  bool _isFav = false;
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final fav = await _favService.isFavorite(widget.meal.id);
    if (mounted) {
      setState(() {
        _isFav = fav;
        _checking = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    final nowFav = await _favService.toggleFavorite(widget.meal);
    if (!mounted) return;

    setState(() => _isFav = nowFav);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          nowFav ? '⭐ Ditambahkan ke favorit' : 'Dihapus dari favorit',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final meal = widget.meal;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // AppBar dengan gambar besar
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                meal.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 4,
                      color: Colors.black54,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
              ),
              background: CachedNetworkImage(
                imageUrl: meal.thumbnail,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  color: Colors.grey.shade300,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (_, __, ___) => Container(
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.broken_image, size: 64),
                ),
              ),
            ),
            actions: [
              // Tombol favorit ⭐
              _checking
                  ? const Padding(
                      padding: EdgeInsets.all(16),
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : IconButton(
                      icon: Icon(
                        _isFav ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 28,
                      ),
                      tooltip: _isFav
                          ? 'Hapus dari favorit'
                          : 'Tambah ke favorit',
                      onPressed: _toggleFavorite,
                    ),
            ],
          ),

          // Konten detail
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Chip kategori & area
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(meal.category),
                        backgroundColor: Colors.orange.shade50,
                      ),
                      Chip(
                        avatar: const Icon(Icons.public, size: 18),
                        label: Text(meal.area),
                        backgroundColor: Colors.blue.shade50,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Bahan-bahan
                  _sectionTitle('🧂 Bahan-bahan'),
                  const SizedBox(height: 8),
                  if (meal.ingredients.isEmpty)
                    const Text('Tidak ada data bahan.')
                  else
                    ...meal.ingredients.map(
                      (ing) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.circle, size: 6),
                            const SizedBox(width: 10),
                            Expanded(child: Text(ing)),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),

                  // Langkah memasak
                  _sectionTitle('👨‍🍳 Cara Membuat'),
                  const SizedBox(height: 8),
                  Text(meal.instructions, style: const TextStyle(height: 1.5)),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
