import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SongsScreen extends StatelessWidget {
  const SongsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de ejemplo de canciones (mas adelante pondre las veridicas)
    final List<Map<String, String>> songs = [
      {
        'title': 'Canción de Ejemplo 1',
        'artist': 'Artista 1',
        'duration': '3:45',
      },
      {
        'title': 'Canción de Ejemplo 2',
        'artist': 'Artista 2',
        'duration': '4:20',
      },
      {
        'title': 'Canción de Ejemplo 3',
        'artist': 'Artista 3',
        'duration': '2:58',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Canciones'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              // Aquí irá la funcionalidad de búsqueda
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.darkGrey, AppTheme.darkBackground],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${songs.length} canciones',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'En tu biblioteca',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.spotifyGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.music_note_rounded,
                      size: 32,
                      color: AppTheme.white,
                    ),
                  ),
                ],
              ),
            ),

            // Lista de canciones
            Expanded(
              child: songs.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.music_off_rounded,
                            size: 80,
                            color: AppTheme.mediumGrey.withOpacity(0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No hay canciones',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Descarga canciones para empezar',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: songs.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) {
                        final song = songs[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: AppTheme.darkGrey.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            leading: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: AppTheme.spotifyGreen.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.music_note_rounded,
                                color: AppTheme.spotifyGreen,
                              ),
                            ),
                            title: Text(
                              song['title']!,
                              style: const TextStyle(
                                color: AppTheme.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Text(
                              song['artist']!,
                              style: const TextStyle(
                                color: AppTheme.mediumGrey,
                                fontSize: 14,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  song['duration']!,
                                  style: const TextStyle(
                                    color: AppTheme.mediumGrey,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  icon: const Icon(
                                    Icons.more_vert_rounded,
                                    color: AppTheme.mediumGrey,
                                  ),
                                  onPressed: () {
                                    // Menú de opciones
                                  },
                                ),
                              ],
                            ),
                            onTap: () {
                              // Reproducir canción
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pop(context);
        },
        backgroundColor: AppTheme.spotifyGreen,
        icon: const Icon(Icons.download_rounded),
        label: const Text(
          'Descargar más',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
