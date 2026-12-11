import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'api_client.dart';
import '../features/produk/produk_repository.dart';

final dioProvider = Provider<Dio>((ref) => ApiClient.dio);

final produkRepoProvider = Provider<ProdukRepository>(
  (ref) => ProdukRepository(ref.watch(dioProvider)),
);
