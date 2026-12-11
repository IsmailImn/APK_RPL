import 'package:material_ui/material_ui.dart';
import '../../app/theme.dart';
import '../../core/format.dart';
import '../../features/produk/foto.dart';
import '../../features/produk/produk.dart';

class KartuProduk extends StatelessWidget {
  const KartuProduk({super.key, required this.produk, this.onTap});
  final Produk produk;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context){
    final p = produk;
    final promo = p.promoAktif;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.line),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Stack(fit: StackFit.expand, children: [
              Foto(path: p.gambar,),
              if(promo != null)
                Positioned(
                  left:10,
                  top:10,
                  child: Chip(
                    label: Text('-${promo.persen.round()}%-'),
                    backgroundColor: AppColors.promo,
                    labelStyle: const TextStyle(color: Colors.white),
                  ),
                ),
            ],),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                p.namaTampilan,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6.0,),
              Text(
                rp(p.hargaAkhir),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: promo != null ? AppColors.promo: AppColors.dark,
                ),
              ),
              if (promo != null)
                Text(
                  rp(p.harga),
                  style: const TextStyle(
                    decoration: TextDecoration.lineThrough,
                    fontSize: 12.0,
                    color: AppColors.muted,
                  ),
                ),
                  
            ],)
          )
        ],),
      ),      
    );
  }
}