class AppConfig{
    //static const apiURL = String.fromEnvironment('API_URL', defaultValue: 'http://127.0.0.1:8000');
    //static const apiURL = String.fromEnvironment('API_URL', defaultValue: 'http://10.0.2.2:8000');
    static const apiURL = String.fromEnvironment('API_URL', defaultValue: 'http://10.72.228.1:8000');
    static const baseApi = '$apiURL/api';

    static String imageUrl(String path) {
    final cleanPath = path.trim();
    if (cleanPath.startsWith('http://') || cleanPath.startsWith('https://')) {
      return Uri.encodeFull(cleanPath);
    }
    final normalized = cleanPath
        .replaceFirst(RegExp(r'^/+'), '')
        .replaceFirst(RegExp(r'^storage/+'), '');
    return '$apiURL/storage/${Uri.encodeFull(normalized)}';
  }
}
