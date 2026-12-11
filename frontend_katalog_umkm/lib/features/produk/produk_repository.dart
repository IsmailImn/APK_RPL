import 'package:dio/dio.dart';
import 'produk.dart';

class HalamanProduk {
    HalamanProduk({
        required this.items,
        required this.halaman,
        required this.terakhir,
    });

    final List<Produk> items;
    final int halaman, terakhir;

    bool get adaLagi => halaman < terakhir;
}

class ProdukRepository {
    ProdukRepository(this._dio);

    final Dio _dio;

    Future<HalamanProduk> ambil(
        {int halaman = 1, String? cari, int? kategoriId}
    ) async {
        try {
            final res = await _dio.get('/produk', queryParameters: {
                'page': halaman,
                if (cari != null && cari.isNotEmpty) 'search':cari,
                if (kategoriId != null) 'kategori_id':kategoriId,
            });
            final p = res.data['data'];
            return HalamanProduk(
                items: (p['data'] as List).map((e) => Produk.fromJson(e)).toList(),
                halaman: p['current_page'],
                terakhir: p['last_page'],
            );
        } on DioException catch(e){
            if (e.response?.statusCode == 404){
                return HalamanProduk(items: [], halaman: 1, terakhir: 1);
            }
            rethrow;
        }
    }
}