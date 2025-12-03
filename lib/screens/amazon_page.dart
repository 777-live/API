import 'package:app/model/amazon_model.dart';
import 'package:app/provider/amazon_provider.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class AmazonPage extends StatelessWidget {
  const AmazonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: context.read<AmazonProvider>().fetchAmazonData(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          } else if (snap.hasData) {
            final AmazonModel data = snap.data as AmazonModel;
            return ListView.builder(
              itemCount: data.data.products.length,
              itemBuilder: (context, index) {
                final product = data.data.products[index];
                return ListTile(
                  leading: Image.network(
                    data.data.products[index].productPhoto,
                  ),
                  title: Text(product.productTitle),
                  subtitle: Text('${product.productPrice} ${product.currency}'),
                );
              },
            );
          } else {
            return const Center(child: Text('No data available'));
          }
        },
      ),
    );
  }
}
