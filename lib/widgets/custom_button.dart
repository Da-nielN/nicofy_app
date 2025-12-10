import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// CustomButton - Botón personalizado estilo NicoFy/Spotify
/// 
/// Este widget crea un botón verde con ícono y texto que mantiene
/// el estilo consistente en toda la aplicación.
/// 
/// CARACTERÍSTICAS:
/// - Color verde Spotify
/// - Bordes redondeados
/// - Ícono + texto
/// - Ancho completo del contenedor padre
/// - Sombra elevada
/// - Animación al presionar
/// 
/// USO:
/// CustomButton(
///   text: 'Descargar',
///   icon: Icons.download_rounded,
///   onPressed: () {
///     // Tu código aquí
///   },
/// )
class CustomButton extends StatelessWidget {
  /// Texto que se mostrará en el botón
  final String text;
  
  /// Función que se ejecutará al presionar el botón
  final VoidCallback onPressed;
  
  /// Ícono que se mostrará a la izquierda del texto
  final IconData icon;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        // Color de fondo del botón (verde Spotify)
        backgroundColor: AppTheme.spotifyGreen,
        
        // Color del texto e ícono (blanco)
        foregroundColor: AppTheme.white,
        
        // Espaciado interno del botón
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 40,
        ),
        
        // Bordes redondeados (30 = muy redondeado, estilo píldora)
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        
        // Elevación/sombra del botón
        elevation: 5,
        
        // Tamaño mínimo del botón
        minimumSize: const Size(double.infinity, 60),
      ),
      child: Row(
        // Centra el ícono y texto
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Ícono a la izquierda
          Icon(icon, size: 28),
          
          // Espacio entre ícono y texto
          const SizedBox(width: 12),
          
          // Texto del botón
          Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5, // Espaciado entre letras
            ),
          ),
        ],
      ),
    );
  }
}

class CustomButtonOutlined extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData icon;

  const CustomButtonOutlined({
    super.key,
    required this.text,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppTheme.spotifyGreen,
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 40,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        side: const BorderSide(
          color: AppTheme.spotifyGreen,
          width: 2,
        ),
        minimumSize: const Size(double.infinity, 60),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// CustomIconButton - Botón circular solo con ícono
/// 
/// Botón pequeño circular, ideal para acciones rápidas.
/// 
/// USO:
/// CustomIconButton(
///   icon: Icons.play_arrow,
///   onPressed: () {},
/// )
class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;

  const CustomIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppTheme.spotifyGreen,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppTheme.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon),
        onPressed: onPressed,
        color: iconColor ?? AppTheme.white,
        iconSize: size * 0.5,
      ),
    );
  }
}