import 'package:material_ui/material_ui.dart';
import '../../core/api_client.dart';
import '../../features/produk/kartu_produk.dart';
import '../../features/produk/produk_repository.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  late final Future<HalamanProduk> _data = ProdukRepository(ApiClient.dio).ambil();

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Lillah Beauty Care')),
      body: FutureBuilder<HalamanProduk>(
        future: _data,
        builder: (context, snap){
          if (snap.connectionState != ConnectionState.done){
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError){
            return Center(child: Text('Gagal: ${snap.error}'),);
          }
          final items = snap.data!.items;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.55,
            ), 
            itemBuilder: (_, i) => KartuProduk(produk: items[i]),
          );
        },
      ),
    );
  }
}