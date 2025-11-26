import 'package:kuisflutter/models/movie.dart';
import 'package:kuisflutter/screens/login_page.dart';
import 'package:kuisflutter/screens/detail_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String username;
  final String? alamat;
  const HomePage({super.key, required this.username, this.alamat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EEDD),
      appBar: AppBar(
        backgroundColor: const Color(0XFF41C9E2),
        title: const Text(
          "Home Page",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout_outlined, color: Colors.red),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          
          Center(
            child: Text(
              "Selamat datang kakak $username 👋",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Color(0xFF008DDA),
              ),
            ),
          ),
          const SizedBox(height: 16),

          
          ...List.generate(movieList.length, (index) {
            return _movieCard(context, index);
          }),
        ],
      ),
    );
  }

  Widget _movieCard(BuildContext context, int index) {
    final movie = movieList[index];
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return DetailPage(index: index);
            },
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        color: const Color(0xFFACE2E1),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  movie.imgUrl,
                  height: 130,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),

              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF008DDA),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Year: ${movie.year}",
                      style: const TextStyle(color: Colors.black87),
                    ),
                    Text(
                      "Rating: ${movie.rating}",
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color: Color(0xFF008DDA),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
