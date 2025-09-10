import 'package:flutter/material.dart';

Widget imageCashed(String? imageUrl) {
  if (imageUrl == null || imageUrl.isEmpty) {
    return Image.asset('assets/images/cloudy.png', fit: BoxFit.cover);
  }
  return Image.network(
    imageUrl,
    fit: BoxFit.cover,
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return Center(
        child: SizedBox(
          width: 40,
          height: 40,
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                      (loadingProgress.expectedTotalBytes ?? 1)
                : null,
            color: Colors.blueAccent,
            strokeWidth: 3,
          ),
        ),
      );
    },
    errorBuilder: (context, error, stackTrace) {
      // Force reload asset image by using UniqueKey
      return Image.asset(
        'assets/images/cloudy.png',
        fit: BoxFit.cover,
        key: UniqueKey(),
      );
    },
  );
}
