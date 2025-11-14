import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Temporary dummy cubit untuk demonstrasi UI
// Nanti akan diganti dengan PostCubit yang sebenarnya
class DummyCubit extends Cubit<String> {
  DummyCubit() : super('initial');

  void showLoading() => emit('loading');
  void showSuccess() => emit('success');
  void showError() => emit('error');
  void reset() => emit('initial');
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Dummy data makanan untuk demonstrasi UI Success state
  final List<Map<String, dynamic>> dummyFoods = const [
    {
      'name': 'Nasi Goreng',
      'price': 25000,
      'category': 'Makanan',
      'available': true,
    },
    {
      'name': 'Mie Ayam',
      'price': 20000,
      'category': 'Makanan',
      'available': true,
    },
    {
      'name': 'Gado-gado',
      'price': 18000,
      'category': 'Makanan',
      'available': true,
    },
    {
      'name': 'Sate Ayam',
      'price': 30000,
      'category': 'Makanan',
      'available': false,
    },
    {'name': 'Bakso', 'price': 15000, 'category': 'Makanan', 'available': true},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Temporary: menggunakan DummyCubit
      // Nanti akan diganti dengan PostCubit
      create: (context) => DummyCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menu Makanan'),
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          elevation: 2,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: BlocBuilder<DummyCubit, String>(
          builder: (context, state) {
            // State: Initial - Tampilkan tombol saja
            if (state == 'initial') {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.restaurant_menu,
                      size: 80,
                      color: Colors.orange,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Menu Makanan',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'Tekan tombol di bawah untuk memuat daftar makanan dari API',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Temporary: menggunakan DummyCubit
                        // Nanti akan diganti dengan context.read<PostCubit>().fetchPosts()
                        context.read<DummyCubit>().showLoading();
                        // Simulasi loading
                        Future.delayed(const Duration(seconds: 2), () {
                          context.read<DummyCubit>().showSuccess();
                        });
                      },
                      icon: const Icon(Icons.restaurant),
                      label: const Text('Muat Menu'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),
              );
            }

            // State: Loading - Tampilkan loading indicator
            if (state == 'loading') {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 24),
                    Text(
                      'Memuat menu makanan...',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              );
            }

            // State: Error - Tampilkan pesan error
            if (state == 'error') {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 80,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Terjadi Kesalahan',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Tidak bisa memuat menu. Cek koneksi internet Anda.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton.icon(
                        onPressed: () {
                          // Temporary: menggunakan DummyCubit
                          // Nanti akan diganti dengan context.read<PostCubit>().fetchPosts()
                          context.read<DummyCubit>().showLoading();
                          Future.delayed(const Duration(seconds: 2), () {
                            context.read<DummyCubit>().showError();
                          });
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Coba Lagi'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          context.read<DummyCubit>().reset();
                        },
                        child: const Text('Kembali'),
                      ),
                    ],
                  ),
                ),
              );
            }

            // State: Success - Tampilkan data
            return Column(
              children: [
                // Header dengan tombol refresh
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.green.shade50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 8),
                          Text(
                            'Menu berhasil dimuat',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              // Temporary: menggunakan DummyCubit
                              // Nanti akan diganti dengan context.read<PostCubit>().fetchPosts()
                              context.read<DummyCubit>().showLoading();
                              Future.delayed(const Duration(seconds: 2), () {
                                context.read<DummyCubit>().showSuccess();
                              });
                            },
                            icon: const Icon(Icons.refresh),
                            tooltip: 'Refresh',
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<DummyCubit>().reset();
                            },
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // List data makanan
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: dummyFoods.length,
                    itemBuilder: (context, index) {
                      final food = dummyFoods[index];
                      final isAvailable = food['available'] as bool;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              // Icon makanan
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.restaurant,
                                  color: Colors.orange.shade700,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(width: 16),
                              // Info makanan
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            food['name'] as String,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isAvailable
                                                ? Colors.green.shade100
                                                : Colors.red.shade100,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                          child: Text(
                                            isAvailable ? 'Tersedia' : 'Habis',
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: isAvailable
                                                  ? Colors.green.shade900
                                                  : Colors.red.shade900,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade100,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                          child: Text(
                                            food['category'] as String,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.blue.shade900,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          'Rp ${(food['price'] as int).toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.orange,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
