import 'package:flutter/material.dart';
import 'package:nicofy_app/widgets/image_slider.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import 'songs_screen.dart';
import 'download_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        //  GRADIENTE  FONDO
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.darkGrey,
              AppTheme.darkBackground,
              AppTheme.black,
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //  LOGO PRINCIPAL
                const Icon(
                  Icons.music_note_rounded,
                  size: 100,
                  color: AppTheme.spotifyGreen,
                ),

                const SizedBox(height: 20),

                // TÍTULO
                Text(
                  'NicoFy',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 48,
                    color: AppTheme.spotifyGreen,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 10),

                const ImageSlider(),

                const SizedBox(height: 80),

                // boton CANCIONES Navega a la pantalla de canciones locales
                CustomButton(
                  text: 'Canciones',
                  icon: Icons.library_music_rounded,
                  onPressed: () {
                    // Navigator.push() abre una nueva pantalla
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SongsScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                //Boton DESCARGAR Navega a la pantalla de descarga
                CustomButton(
                  text: 'Descargar',
                  icon: Icons.download_rounded,
                  onPressed: () {
                    // Navigator.push() abre una nueva pantalla
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DownloadScreen(),
                      ),
                    );
                  },
                ),

                const Spacer(),

                Text(
                  'v1.0.0',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    color: AppTheme.mediumGrey.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
