class Promo{
    Promo({required this.persen, required this.mulai, required this.selesai});

    final double persen;
    final DateTime mulai, selesai;

    factory Promo.fromJson(Map<String, dynamic> j) => Promo(
        persen: double.tryParse(j['persen_diskon']?.toString() ?? '0') ?? 0.0,
        mulai: DateTime.tryParse(j['tanggal_mulai']?.toString() ?? '') ?? DateTime.now(),
        selesai: DateTime.tryParse(j['tanggal_selesai']?.toString() ?? '') ?? DateTime.now(),
    );


    bool get aktif {
        final n = DateTime.now();
        return n.isAfter(mulai) && n.isBefore(selesai);
    }
}

class Produk {
    Produk({
        required this.id,
        required this.nama,
        required this.deskripsi,
        required this.harga,
        required this.stok,
        required this.status,
        this.gambar,
        this.promo = const [],
    });

    final int id, harga, stok;
    final String nama, deskripsi, status;
    final String? gambar;
    final List<Promo> promo;

    factory Produk.fromJson(Map<String, dynamic> j) {
        final listGambar = (j['gambar_produk'] as List?) ?? [];
        String? pathFoto;
        if (listGambar.isNotEmpty) {
            final pertama = listGambar.first;
            pathFoto = pertama is Map ? pertama['path_gambar']?.toString() : pertama?.toString();
        }
        return Produk(
            id : j['id'] ?? 0,
            nama : j['nama_produk'] ?? '',
            deskripsi : j['deskripsi'] ?? '',
            harga : j['harga'] ?? 0,
            stok : j['stok'] ?? 0,
            status : j['status_aktif'] ?? '',
            //gambar: gambar.isEmpty ? null: gambar.first['gambar_path'],
            gambar: pathFoto ?? j['path_gambar'] ?? j['gambar'],
            promo: ((j['promosi'] as List?) ?? []).map((e) => Promo.fromJson(e)).toList()
        );
    } 

    String get namaTampilan => nama.replaceFirst(RegExp('^LILLAH BEAUTY CARE ', caseSensitive: false), '').trim();

    Promo? get promoAktif {
        for (final p in promo){
            if(p.aktif) return p;
        }
        return null;
    }

    int get hargaAkhir {
        final p = promoAktif;
        return p == null ? harga : (harga * (1 - p.persen/100)).round();
    }
}