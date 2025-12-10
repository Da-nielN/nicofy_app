import 'package:flutter/material.dart';

/// AppTheme - Configuración central de todos los estilos visuales de NicoFy
/// 
/// Este archivo contiene:
/// - Paleta de colores (estilo Spotify)
/// - Configuración del tema oscuro
/// - Estilos de texto predefinidos
/// - Estilos de componentes (AppBar, TextField, etc.)
/// 
class AppTheme {
  // PALETA DE COLORES ESTILO SPOTIFY
  
  /// Color verde principal de Spotify (#1DB954)
  /// para botones principales, acentos, elementos destacados
  static const Color spotifyGreen = Color(0xFF1DB954);
  
  /// Fondo oscuro principal (#121212)
  /// para: fondo de pantallas
  static const Color darkBackground = Color(0xFF121212);
  
  /// Gris oscuro (#282828)
  /// para tarjetas, contenedores elevados, campos de texto
  static const Color darkGrey = Color(0xFF282828);
  
  /// Gris medio (#B3B3B3)
  ///  para texto secundario, íconos deshabilitados, subtítulos
  static const Color mediumGrey = Color(0xFFB3B3B3);
  
  /// Blanco puro (#FFFFFF)
  /// para texto principal, íconos principales
  static const Color white = Color(0xFFFFFFFF);
  
  /// Negro puro (#000000)
  /// para sombras, fondos más oscuros en gradientes
  static const Color black = Color(0xFF000000);

  //  TEMA OSCURO DE LA APLICACIÓN 
  
  /// Tema oscuro completo de NicoFy
  /// Este tema se aplica globalmente en main.dart
  static ThemeData darkTheme = ThemeData(
    useMaterial3: false,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackground,
    primaryColor: spotifyGreen,
    
    //  ESTILO DE LA BARRA SUPERIOR (AppBar) 
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBackground,
      elevation: 0, // Sin sombra
      centerTitle: true, 
      titleTextStyle: TextStyle(
        color: white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: white),
    ),

    //  ESTILOS DE TEXTO 
    // Úsalos con: Theme.of(context).textTheme.headlineLarge
    textTheme: const TextTheme(
      // Ejemplo: Título principal de pantallas
      headlineLarge: TextStyle(
        color: white,
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      
      // Títulos medianos (24px, negrita)
      // Ejemplo: Subtítulos de secciones
      headlineMedium: TextStyle(
        color: white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      
      // Texto normal grande (16px)
      // Ejemplo: Texto principal en párrafos
      bodyLarge: TextStyle(
        color: white,
        fontSize: 16,
      ),
      
      // Texto secundario (14px, gris)
      // Ejemplo: Descripciones, subtítulos de listas
      bodyMedium: TextStyle(
        color: mediumGrey,
        fontSize: 14,
      ),
    ),

    // ESTILO DE CAMPOS DE TEXTO (TextField) 
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkGrey,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none, // Sin borde
      ),
      hintStyle: const TextStyle(color: mediumGrey),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
    ),

    //  ESTILO DE ÍCONOS 
    iconTheme: const IconThemeData(
      color: white,
      size: 24,
    ),

    //  ESTILO DE BOTONES ELEVADOS 
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: spotifyGreen,
        foregroundColor: white,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    ),

    //  ESTILO DE TARJETAS 
    cardTheme: CardThemeData(
      color: darkGrey,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ); 
  
  //  GRADIENTES PERSONALIZADOS 
  
  /// Gradiente principal para fondos de pantalla
  /// Va de gris oscuro a negro
  static BoxDecoration mainGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        darkGrey,
        darkBackground,
        black,
      ],
    ),
  );
  
  /// Gradiente secundario (más sutil)
  static BoxDecoration subtleGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        darkGrey,
        darkBackground,
      ],
    ),
  );
}