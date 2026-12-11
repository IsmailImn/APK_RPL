import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import 'produk.dart';

class KatalogState{
  const KatalogState({
    this.items = const [],
    this.halaman = 1,
    this.adaLagi = false,
    this.cari = '',
    this.kategoriId,
  });

  final List<Produk> items;
  final int halaman;
  final bool adaLagi;
  final String cari;
  final int? kategoriId;
}

class KatalogNotifier extends AsyncNotifier<KatalogState>{
  bool _sedangMuat = false;

  @override
  Future<KatalogState> build() => _muatAwal(cari:'', kategoriId: null);

  Future<KatalogState> _muatAwal({
    required String cari,
    int? kategoriId,
  }) async {
    final h = await ref.read(produkRepoProvider).ambil(cari: cari, kategoriId:kategoriId);

    return KatalogState(
      items: h.items,
      halaman: h.halaman,
      adaLagi: h.adaLagi,
      cari: cari,
      kategoriId: kategoriId,
    );
  }

  Future<void> ubahFilter({required String cari, int? kategoriId}) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(
      () => _muatAwal(cari: cari, kategoriId: kategoriId)
    );
  }

  Future<void> muatLagi() async {
    final s = state.value;

    if(s == null || !s.adaLagi || _sedangMuat) return;

    _sedangMuat = true;
    try{
      final h = await ref.read(produkRepoProvider).ambil(
        halaman: s.halaman + 1,
        cari: s.cari,
        kategoriId: s.kategoriId,
      );

      state = AsyncData(
        KatalogState(
          items: [...s.items, ...h.items],
          halaman: h.halaman,
          adaLagi: h.adaLagi,
          cari: s.cari,
          kategoriId: s.kategoriId,
        ),
      );
    } finally {
      _sedangMuat = false;
    }
  }
}

final katalogProvider = AsyncNotifierProvider<KatalogNotifier, KatalogState>(KatalogNotifier.new);