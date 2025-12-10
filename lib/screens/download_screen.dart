import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:media_store_plus/media_store_plus.dart';

class DownloadScreen extends StatefulWidget {
  const DownloadScreen({super.key});

  @override
  State<DownloadScreen> createState() => _DownloadScreenState();
}

final mediaStore = MediaStore();

class _DownloadScreenState extends State<DownloadScreen> {
  final TextEditingController _urlController = TextEditingController();
  bool _isDownloading = false;

  @override
  void initState() {
    super.initState();
    _initializeMediaStore();
  }

  Future<void> _initializeMediaStore() async {
    await MediaStore.ensureInitialized();

    MediaStore.appFolder = "nicofy"; // nombre de la carpeta
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  /// Solicitar permiso de almacenamiento (Android)
  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.audio.request();
      return status.isGranted;
    }
    return true;
  }

  /// Guardar canción en la carpeta nicofy
  Future<String?> saveFileToMusicDirectory(
    String fileName,
    List<int> bytes,
  ) async {
    if (Platform.isAndroid) {
      final tempDir = await getTemporaryDirectory();
      final tempFilePath = '${tempDir.path}/$fileName';
      final tempFile = File(tempFilePath);
      await tempFile.writeAsBytes(bytes);

      final saveInfo = await mediaStore.saveFile(
        tempFilePath: tempFilePath,
        dirType: DirType.audio,
        dirName: DirName.music,
      );

      if (await tempFile.exists()) {
        await tempFile.delete();
      }

      return saveInfo?.uri.toString();
    } else {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(bytes);
      return file.path;
    }
  }

  Future<void> _pasteFromClipboard() async {
    final clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
    if (clipboardData != null && clipboardData.text != null) {
      setState(() {
        _urlController.text = clipboardData.text!;
      });
    }
  }

  Future<void> _downloadSong() async {
    if (_urlController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, ingresa un enlace'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isDownloading = true);

    try {
      // 🔹 Solicitar permiso
      bool granted = await requestStoragePermission();
      if (!granted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Permiso de almacenamiento denegado'),
            backgroundColor: Colors.red,
          ),
        );
        setState(() => _isDownloading = false);
        return;
      }

      // Endpoint del backend, si es apk cambia xd
      final url = Uri.parse('http://10.0.2.2:8000/download');

      // 🔹 POST con el link de la canción
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'url': _urlController.text}),
      );

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;

        // NOMBRE ORIGINAL DEL BACKEND
        String? originalFileName;

        final contentDisp = response.headers['content-disposition'];
        if (contentDisp != null) {
          final regex = RegExp(r'filename="(.+)"');
          final match = regex.firstMatch(contentDisp);
          if (match != null) {
            originalFileName = match.group(1);
          }
        }

        final fileName =
            originalFileName ??
            'song_${DateTime.now().millisecondsSinceEpoch}.mp3';

        // Guardar cancion usando MediaStorePlus
        String? savedPath = await saveFileToMusicDirectory(fileName, bytes);

        if (savedPath != null && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Canción guardada como: $fileName'),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          throw 'No se pudo guardar la canción';
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error del servidor: ${response.statusCode}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isDownloading = false);
      _urlController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Descargar Canción'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.darkGrey, AppTheme.darkBackground],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: AppTheme.spotifyGreen.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.cloud_download_rounded,
                    size: 80,
                    color: AppTheme.spotifyGreen,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Descarga música :D',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Pega el enlace de la canción que deseas descargar',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _urlController,
                style: const TextStyle(color: AppTheme.white),
                decoration: InputDecoration(
                  hintText: 'https://ejemplo.com/cancion',
                  prefixIcon: const Icon(
                    Icons.link_rounded,
                    color: AppTheme.spotifyGreen,
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.content_paste_rounded,
                      color: AppTheme.spotifyGreen,
                    ),
                    onPressed: _pasteFromClipboard,
                    tooltip: 'Pegar desde portapapeles',
                  ),
                ),
                keyboardType: TextInputType.url,
                maxLines: 3,
                minLines: 1,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _isDownloading ? null : _downloadSong,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.spotifyGreen,
                    foregroundColor: AppTheme.white,
                    disabledBackgroundColor: AppTheme.darkGrey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: _isDownloading
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: AppTheme.white,
                                strokeWidth: 2,
                              ),
                            ),
                            SizedBox(width: 16),
                            Text(
                              'Descargando...',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.download_rounded, size: 28),
                            SizedBox(width: 12),
                            Text(
                              'Descargar',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.darkGrey.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.spotifyGreen.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          color: AppTheme.spotifyGreen,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Información',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      Icons.check_circle_outline_rounded,
                      'Prende el servidor 🙂',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      Icons.high_quality_rounded,
                      'Descarga lo que quieras c: ',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Descargas recientes',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.history_rounded,
                      size: 60,
                      color: AppTheme.mediumGrey.withOpacity(0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No hay descargas recientes',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.mediumGrey, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: AppTheme.mediumGrey, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
