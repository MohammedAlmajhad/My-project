import 'package:flutter/material.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.black, // لون الخلفية أسود
      appBar: AppBar(
        title: const Text( "أفضل الأماكن السياحية في قطر "),
        backgroundColor:Colors.blueGrey,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          placeCard(
            context,
            screenWidth,
            "جزيرة اللؤلؤة",
            " جزيرة اللؤلؤة بالدوحة وجهة فاخرة للسكن والترفيه والتسوق على البحر",
            "asset/image/ma.jpg",
          ),
          placeCard(
            context,
            screenWidth,
                    "كتارا",
               "كتارا بالدوحة وجهة ثقافية وتراثية تعكس الفنون والهوية القطرية",
            
            "asset/image/ktar.jpg.jpg",
          ),
          placeCard(
            context,
            screenWidth,
            "متحف قطر الوطني",
          "عرض تاريخ قطر في مبنى مستوحى من وردة الصحراء",
            "asset/image/mthf.jpg",
          ),
          placeCard(
            context,
            screenWidth,
            "سوق واقف ",
            "سوق تقليدي يجمع التسوق والتراث والثقافة القطرية",
            "asset/image/wagf.jpg",
          ),
         
        ],
      ),
    );
  }

  Widget placeCard(BuildContext context, double width, String name, String desc, String image) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: width,
            height: width * 0.5,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailsScreen(placeName: name)),
              );
            },
            child: const Text("Explore"),
          ),
        ],
      ),
    );
  }
}

