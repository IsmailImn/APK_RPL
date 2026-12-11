import 'package:material_ui/material_ui.dart';
import '../../app/theme.dart';
import '../../core/config.dart';

class Foto extends StatelessWidget {
    const Foto({super.key, this.path});
    final String? path;

    @override
    Widget build(BuildContext context){
        const kosong = ColoredBox(
            color: AppColors.sageLight,
            child: Center(child: Icon(Icons.image_outlined)),
        );

        if (path == null || path!.trim().isEmpty) return kosong;
        return Image.network(
            AppConfig.imageUrl(path!),
            fit: BoxFit.cover,
            webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
            errorBuilder: (context, error, stackTrace) {
                debugPrint('Gagal memuat gambar (${AppConfig.imageUrl(path!)}): $error');
                return kosong;
            },
        );
    }
}