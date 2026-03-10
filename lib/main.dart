import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: const Color(0xffFFFFFF),
        surfaceTintColor: const Color(0xffFFFFFF),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                      decoration: BoxDecoration(color: const Color(0xffFFFFFF)),
                      child: const FirstBlock(),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
                      decoration: BoxDecoration(
                        color: const Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const SecondBlock(),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 500)),
        ],
      ),
    );
  }
}

class FirstBlock extends StatelessWidget {
  const FirstBlock({super.key});

  Widget _buildMainStars() {
    return const Row(
      children: [
        Icon(Icons.star, color: Color(0xFFF6C443), size: 22),
        Icon(Icons.star, color: Color(0xFFF6C443), size: 22),
        Icon(Icons.star, color: Color(0xFFF6C443), size: 22),
        Icon(Icons.star, color: Color(0xFFF6C443), size: 22),
        Icon(Icons.star_half, color: Color(0xFFF6C443), size: 22),
      ],
    );
  }

  Widget _buildRow({required int filled, required String count}) {
    return Row(
      children: [
        SizedBox(
          width: 86,
          child: Row(
            children: List.generate(
              5,
              (index) => Icon(
                index < filled ? Icons.star : Icons.star_border,
                color: const Color(0xFFF6C443),
                size: 16,
              ),
            ),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              const SizedBox(width: 6),
              Expanded(
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                count,
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              '4.5',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 6),
            _buildMainStars(),
            const Spacer(),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Оставить отзыв',
                style: TextStyle(
                  color: Color(0xFF4D86F7),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        const Text(
          'На основании 5 отзывов',
          style: TextStyle(fontSize: 14, color: Color(0xFF9E9E9E)),
        ),
        const SizedBox(height: 10),
        _buildRow(filled: 5, count: '1 412'),
        const SizedBox(height: 4),
        _buildRow(filled: 4, count: '891 123'),
        const SizedBox(height: 4),
        _buildRow(filled: 3, count: '90 123'),
        const SizedBox(height: 4),
        _buildRow(filled: 2, count: '1 092'),
        const SizedBox(height: 4),
        _buildRow(filled: 1, count: '98'),
      ],
    );
  }
}

class SecondBlock extends StatelessWidget {
  const SecondBlock({super.key});

  @override
  Widget build(BuildContext context) {
    const imagePath = 'assets/images/image1.jpg';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 19,
              backgroundImage: AssetImage(imagePath),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Джотаро Куджо',
                    style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: List.generate(
                      5,
                      (index) => const Icon(
                        Icons.star,
                        color: Color(0xFFF6C443),
                        size: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Text(
              '12.12.12',
              style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Отличный продавец, буду заказывать ещё! Очень надежный',
          style: TextStyle(fontSize: 16, height: 1.2, color: Colors.black),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 82,
          child: Row(
            children: [
              for (var index = 0; index < 4; index++) ...[
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(imagePath, fit: BoxFit.cover),
                        if (index == 3)
                          Container(
                            color: Colors.black.withOpacity(0.35),
                            alignment: Alignment.center,
                            child: const Text(
                              '+12',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                if (index != 3) const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'Было полезно',
                style: TextStyle(fontSize: 13, color: Color(0xff989898)),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.thumb_up_alt_outlined,
                size: 16,
                color: Color(0xff989898),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
