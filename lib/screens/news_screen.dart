import 'package:flutter/material.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({Key? key}) : super(key: key);

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final List<Map<String, dynamic>> _newsData = [
    {
      'title': 'Flutter 3.5 Dirilis dengan Fitur Baru',
      'description':
      'Google mengumumkan peluncuran Flutter 3.5 dengan berbagai peningkatan performa dan fitur baru yang memudahkan developer.',
      'category': 'Teknologi',
      'image': Icons.phone_android,
      'date': '5 Nov 2025',
    },
    {
      'title': 'AI Mengubah Cara Kita Bekerja',
      'description':
      'Artificial Intelligence semakin berkembang dan mengubah berbagai industri di seluruh dunia.',
      'category': 'AI & ML',
      'image': Icons.psychology,
      'date': '4 Nov 2025',
    },
    {
      'title': 'Tips Optimasi Aplikasi Mobile',
      'description':
      'Pelajari cara mengoptimalkan performa aplikasi mobile Anda untuk pengalaman pengguna yang lebih baik.',
      'category': 'Development',
      'image': Icons.code,
      'date': '3 Nov 2025',
    },
    {
      'title': 'Keamanan Data di Era Digital',
      'description':
      'Pentingnya menjaga keamanan data pribadi dan bisnis di tengah ancaman cyber yang semakin canggih.',
      'category': 'Security',
      'image': Icons.security,
      'date': '2 Nov 2025',
    },
    {
      'title': 'Cloud Computing untuk Startup',
      'description':
      'Bagaimana startup dapat memanfaatkan cloud computing untuk mengembangkan bisnis mereka dengan efisien.',
      'category': 'Cloud',
      'image': Icons.cloud_circle,
      'date': '1 Nov 2025',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _newsData.length,
        itemBuilder: (context, index) {
          final news = _newsData[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              onTap: () {
                _showNewsDetail(context, news);
              },
              borderRadius: BorderRadius.circular(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        news['image'],
                        size: 80,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                news['category'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              news['date'],
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          news['title'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          news['description'],
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 14,
                          ),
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
    );
  }

  void _showNewsDetail(BuildContext context, Map<String, dynamic> news) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(news['title']),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                news['image'],
                size: 60,
                color: Colors.blue,
              ),
              const SizedBox(height: 16),
              Text(
                'Kategori: ${news['category']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Tanggal: ${news['date']}'),
              const SizedBox(height: 16),
              Text(news['description']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}