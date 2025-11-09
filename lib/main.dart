// ignore_for_file: deprecated_member_use, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert'; // No longer needed as per previous discussion
import 'package:http/http.dart' as http; // No longer needed as per previous discussion

// Defining the core brand color for easy reuse.
const Color pathaoRed = Color(0xFFE53935);
const Color pathaoBlue =
    Color(0xFF1976D2); // Used for the accessibility menu theme

// --- 1. MOCK LOCALIZATION DATA (Expanded for more languages) ---
// A simplified structure to demonstrate language switching.
const Map<String, Map<String, String>> localizedStrings = {
  'en': {
    'appTitle': 'Accessible Ride',
    'menuTitle': 'Accessibility menu',
    'language': 'English',
    'languageSelection': 'Select Language',
    'rideNow': 'Now',
    'contentAdjustments': 'Content adjustments',
    'adjustFontSize': 'Adjust Font Size',
    'highlightTitle': 'Highlight Title',
    'highlightLinks': 'Highlight Links',
    'dyslexiaFont': 'Dyslexia Font',
    'letterSpacing': 'Letter Spacing',
    'lineHeight': 'Line Height',
    'fontWeight': 'Font Weight',
    'alignLeft': 'Align Left',
    'colourAdjustments': 'Colour adjustments',
    'darkContrast': 'Dark Contrast',
    'lightContrast': 'Light Contrast',
    'highContrast': 'High Contrast',
    'highSaturation': 'High Saturation',
    'lowSaturation': 'Low Saturation',
    'monochrome': 'Monochrome',
    'navigationAdjustments': 'Navigation adjustments',
    'readingGuide': 'Reading Guide',
    'stopAnimations': 'Stop Animations',
    'bigCursor': 'Big Cursor',
    'resetSettings': 'Reset settings',
    'pickupLocation': 'Pickup Location',
    'dropoffLocation': 'Drop-off Location',
    'ridePreferences': 'Ride Preferences',
    'scheduleForLater': 'Schedule for Later',
    'selectDateTime': 'Select Date & Time',
    'scheduled': 'Scheduled:',
    'accessibilityFeatures': 'Accessibility Features',
    'liftsRamps': 'Lifts/Ramps',
    'sppechFriendly': 'sppech-Friendly',
    'deafFriendly': 'Deaf-Friendly',
    'elderlyAssistance': 'Elderly Assistance',
    'specialRequests': 'Special Requests (Optional)',
    'hintText': 'Any additional requirements or notes...',
    'bookRideButton': 'Book Accessible Ride',
    'bookingRide': 'Booking Ride...',
    'bookingConfirmed': 'Booking Confirmed',
    'bookAnother': 'Book Another',
    'share': 'Share',
    'selectTimeError': 'Please select a time for your scheduled ride',
    'bookingSuccess': 'Ride booked successfully!',
    'bookingFailed': 'Failed to book ride. Try again!',
    'connectionError': 'Error connecting to server:',
  },
  'es': {
    'appTitle': 'Viaje Accesible',
    'menuTitle': 'Menú de accesibilidad',
    'language': 'Español',
    'languageSelection': 'Seleccionar idioma',
    'rideNow': 'Ahora',
    'contentAdjustments': 'Ajustes de Contenido',
    'adjustFontSize': 'Ajustar Tamaño de Fuente',
    'highlightTitle': 'Resaltar Título',
    'highlightLinks': 'Resaltar Enlaces',
    'dyslexiaFont': 'Fuente Dislexia',
    'letterSpacing': 'Espaciado de Letras',
    'lineHeight': 'Altura de Línea',
    'fontWeight': 'Grosor de Fuente',
    'alignLeft': 'Alinear a la Izquierda',
    'colourAdjustments': 'Ajustes de Color',
    'darkContrast': 'Contraste Oscuro',
    'lightContrast': 'Contraste Claro',
    'highContrast': 'Alto Contraste',
    'highSaturation': 'Saturación Alta',
    'lowSaturation': 'Saturación Baja',
    'monochrome': 'Monocromo',
    'navigationAdjustments': 'Ajustes de Navegación',
    'readingGuide': 'Guía de Lectura',
    'stopAnimations': 'Detener Animaciones',
    'bigCursor': 'Cursor Grande',
    'resetSettings': 'Restablecer configuración',
    'pickupLocation': 'Ubicación de Recogida',
    'dropoffLocation': 'Ubicación de Destino',
    'ridePreferences': 'Preferencias de Viaje',
    'scheduleForLater': 'Programar para Más Tarde',
    'selectDateTime': 'Seleccionar Fecha y Hora',
    'scheduled': 'Programado:',
    'accessibilityFeatures': 'Funciones de Accesibilidad',
    'liftsRamps': 'Ascensores/Rampas',
    'speechFriendly': 'Apto para Ciegos',
    'deafFriendly': 'Apto para Sordos',
    'elderlyAssistance': 'Asistencia para Mayores',
    'specialRequests': 'Solicitudes Especiales (Opcional)',
    'hintText': 'Cualquier requisito o nota adicional...',
    'bookRideButton': 'Reservar Viaje Accesible',
    'bookingRide': 'Reservando Viaje...',
    'bookingConfirmed': 'Reserva Confirmada',
    'bookAnother': 'Reservar Otro',
    'share': 'Compartir',
    'selectTimeError': 'Seleccione una hora para su viaje programado',
    'bookingSuccess': '¡Viaje reservado con éxito!',
    'bookingFailed': 'No se pudo reservar el viaje. ¡Inténtalo de nuevo!',
    'connectionError': 'Error de conexión con el servidor:',
  },
  'ne': {
    // Nepali translations (compulsory)
    'appTitle': 'पहुँच योग्य यात्रा',
    'menuTitle': 'पहुँच योग्यता मेनु',
    'language': 'नेपाली',
    'languageSelection': 'भाषा चयन गर्नुहोस्',
    'rideNow': 'अहिले',
    'contentAdjustments': 'सामग्री समायोजन',
    'adjustFontSize': 'फन्ट साइज समायोजन गर्नुहोस्',
    'highlightTitle': 'शीर्षक हाइलाइट गर्नुहोस्',
    'highlightLinks': 'लिंकहरू हाइलाइट गर्नुहोस्',
    'dyslexiaFont': 'डिस्लेक्सिया फन्ट',
    'letterSpacing': 'अक्षर दूरी',
    'lineHeight': 'लाइन उचाई',
    'fontWeight': 'फन्ट वजन',
    'alignLeft': 'बायाँ पङ्क्तिबद्ध गर्नुहोस्',
    'colourAdjustments': 'रंग समायोजन',
    'darkContrast': 'गाढा कन्ट्रास्ट',
    'lightContrast': 'हल्का कन्ट्रास्ट',
    'highContrast': 'उच्च कन्ट्रास्ट',
    'highSaturation': 'उच्च सन्तृप्ति',
    'lowSaturation': 'कम सन्तृप्ति',
    'monochrome': 'मोनोक्रोम',
    'navigationAdjustments': 'नेभिगेसन समायोजन',
    'readingGuide': 'पढ्ने गाइड',
    'stopAnimations': 'एनिमेशन रोक्नुहोस्',
    'bigCursor': 'ठूलो कर्सर',
    'resetSettings': 'सेटिङहरू रिसेट गर्नुहोस्',
    'pickupLocation': 'पिकअप स्थान',
    'dropoffLocation': 'ड्रप-अफ स्थान',
    'ridePreferences': 'यात्रा प्राथमिकताहरू',
    'scheduleForLater': 'पछि लागि तालिका',
    'selectDateTime': 'मिति र समय चयन गर्नुहोस्',
    'scheduled': 'तालिकाबद्ध:',
    'accessibilityFeatures': 'पहुँच योग्यता सुविधाहरू',
    'liftsRamps': 'लिफ्ट/र्याम्प',
    'speechFriendly': 'अन्धो-मैत्री',
    'deafFriendly': 'बहिरा-मैत्री',
    'elderlyAssistance': 'ज्येष्ठ नागरिक सहायता',
    'specialRequests': 'विशेष अनुरोधहरू (ऐच्छिक)',
    'hintText': 'कुनै पनि अतिरिक्त आवश्यकता वा नोटहरू...',
    'bookRideButton': 'पहुँच योग्य यात्रा बुक गर्नुहोस्',
    'bookingRide': 'यात्रा बुक गर्दै...',
    'bookingConfirmed': 'बुकिङ पुष्टि भयो',
    'bookAnother': 'अर्को बुक गर्नुहोस्',
    'share': 'साझेदारी गर्नुहोस्',
    'selectTimeError':
        'कृपया तपाईंको निर्धारित यात्राको लागि समय चयन गर्नुहोस्',
    'bookingSuccess': 'यात्रा सफलतापूर्वक बुक भयो!',
    'bookingFailed': 'यात्रा बुक गर्न असफल भयो। फेरि प्रयास गर्नुहोस्!',
    'connectionError': 'सर्भरमा जडान त्रुटि:',
  },
  // Placeholders for other languages (you can add more as needed)
  'fr': {
    'appTitle': 'Course Accessible',
    'language': 'Français',
    'menuTitle': 'Menu d\'accessibilité',
    'rideNow': 'Maintenant',
    'languageSelection': 'Sélection de la langue'
  },
  'de': {
    'appTitle': 'Barrierefreie Fahrt',
    'language': 'Deutsch',
    'menuTitle': 'Barrierefreiheitsmenü',
    'rideNow': 'Jetzt',
    'languageSelection': 'Sprachauswahl'
  },
  'zh': {
    'appTitle': '无障碍乘车',
    'language': '中文',
    'menuTitle': '无障碍菜单',
    'rideNow': '现在',
    'languageSelection': '选择语言'
  },
  'ja': {
    'appTitle': 'バリアフリー乗車',
    'language': '日本語',
    'menuTitle': 'アクセシビリティメニュー',
    'rideNow': '今すぐ',
    'languageSelection': '言語選択'
  },
  'ru': {
    'appTitle': 'Доступная поездка',
    'language': 'Русский',
    'menuTitle': 'Меню доступности',
    'rideNow': 'Сейчас',
    'languageSelection': 'Выбор языка'
  },
  'ar': {
    'appTitle': 'رحلة ميسرة',
    'language': 'العربية',
    'menuTitle': 'قائمة الوصول',
    'rideNow': 'الآن',
    'languageSelection': 'اختر اللغة'
  },
  'hi': {
    'appTitle': 'सुलभ सवारी',
    'language': 'हिन्दी',
    'menuTitle': 'पहुंच क्षमता मेनू',
    'rideNow': 'अभी',
    'languageSelection': 'भाषा चुने'
  },
  // ... add more languages here if you have translations for them
  // For over 50 languages, you'd integrate a proper localization package and services.
};

// --- 2. ACCESSIBILITY SETTINGS STATE ---
class AccessibilitySettings {
  String languageCode = 'en';
  double fontSizeScale = 1.0; // 100%
  bool highlightTitle = false;
  bool highlightLinks = false;
  bool dyslexiaFont = false;
  double letterSpacing = 0.0;
  double lineHeight = 1.5;
  FontWeight fontWeight = FontWeight.normal;
  TextAlign alignLeft = TextAlign.start;

  // Color adjustments
  String contrastMode = 'none'; // 'dark', 'light', 'high'
  String colorFilter = 'none'; // 'highSat', 'lowSat', 'monochrome'

  // Navigation adjustments
  bool readingGuide = false;
  bool stopAnimations = false;
  bool bigCursor = false;

  AccessibilitySettings copyWith({
    String? languageCode,
    double? fontSizeScale,
    bool? highlightTitle,
    bool? highlightLinks,
    bool? dyslexiaFont,
    double? letterSpacing,
    double? lineHeight,
    FontWeight? fontWeight,
    TextAlign? alignLeft,
    String? contrastMode,
    String? colorFilter,
    bool? readingGuide,
    bool? stopAnimations,
    bool? bigCursor,
  }) {
    return AccessibilitySettings()
      ..languageCode = languageCode ?? this.languageCode
      ..fontSizeScale = fontSizeScale ?? this.fontSizeScale
      ..highlightTitle = highlightTitle ?? this.highlightTitle
      ..highlightLinks = highlightLinks ?? this.highlightLinks
      ..dyslexiaFont = dyslexiaFont ?? this.dyslexiaFont
      ..letterSpacing = letterSpacing ?? this.letterSpacing
      ..lineHeight = lineHeight ?? this.lineHeight
      ..fontWeight = fontWeight ?? this.fontWeight
      ..alignLeft = alignLeft ?? this.alignLeft
      ..contrastMode = contrastMode ?? this.contrastMode
      ..colorFilter = colorFilter ?? this.colorFilter
      ..readingGuide = readingGuide ?? this.readingGuide
      ..stopAnimations = stopAnimations ?? this.stopAnimations
      ..bigCursor = bigCursor ?? this.bigCursor;
  }

  void reset() {
    languageCode = 'en'; // Reset to default English
    fontSizeScale = 1.0;
    highlightTitle = false;
    highlightLinks = false;
    dyslexiaFont = false;
    letterSpacing = 0.0;
    lineHeight = 1.5;
    fontWeight = FontWeight.normal;
    alignLeft = TextAlign.start;
    contrastMode = 'none';
    colorFilter = 'none';
    readingGuide = false;
    stopAnimations = false;
    bigCursor = false;
  }

  Map<String, String> get currentLocalization =>
      localizedStrings[languageCode] ?? localizedStrings['en']!;
}

// --- 3. STATEFUL WIDGET TO MANAGE ACCESSIBILITY STATE ---
class MyAppWrapper extends StatefulWidget {
  const MyAppWrapper({super.key});

  @override
  State<MyAppWrapper> createState() => _MyAppWrapperState();
}

class _MyAppWrapperState extends State<MyAppWrapper> {
  final AccessibilitySettings _settings = AccessibilitySettings();

  void updateSettings(AccessibilitySettings newSettings) {
    setState(() {
      _settings.languageCode = newSettings.languageCode;
      _settings.fontSizeScale = newSettings.fontSizeScale;
      _settings.highlightTitle = newSettings.highlightTitle;
      _settings.highlightLinks = newSettings.highlightLinks;
      _settings.dyslexiaFont = newSettings.dyslexiaFont;
      _settings.letterSpacing = newSettings.letterSpacing;
      _settings.lineHeight = newSettings.lineHeight;
      _settings.fontWeight = newSettings.fontWeight;
      _settings.alignLeft = newSettings.alignLeft;
      _settings.contrastMode = newSettings.contrastMode;
      _settings.colorFilter = newSettings.colorFilter;
      _settings.readingGuide = newSettings.readingGuide;
      _settings.stopAnimations = newSettings.stopAnimations;
      _settings.bigCursor = newSettings.bigCursor;
    });
  }

  void resetSettings() {
    setState(() {
      _settings.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Define the theme modifications based on accessibility settings
    final bool isHighContrast = _settings.contrastMode == 'high';
    final Brightness brightness = _settings.contrastMode == 'dark'
        ? Brightness.dark
        : _settings.contrastMode == 'light'
            ? Brightness.light
            : isHighContrast
                ? Brightness
                    .dark // High contrast implies dark background for visibility
                : Brightness.light;
    final Color primaryColor = isHighContrast ? Colors.yellow : pathaoRed;
    final Color backgroundColor = isHighContrast
        ? Colors.black // High contrast forces black background
        : _settings.contrastMode == 'dark'
            ? Colors.grey.shade900
            : const Color(0xFFF5F5F5);

    return MaterialApp(
      title: _settings.currentLocalization['appTitle']!,
      debugShowCheckedModeBanner: false,
      // Apply the accessibility-modified theme
      theme: ThemeData(
        useMaterial3: true,
        brightness: brightness,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: pathaoRed,
          primary: primaryColor,
          secondary: isHighContrast ? Colors.orange : Colors.deepOrange,
          surface: isHighContrast ? Colors.black : const Color(0xFFF5F5F5),
          background: backgroundColor, // Ensure background matches
          onPrimary: isHighContrast ? Colors.black : Colors.white,
          onSurface: isHighContrast ? Colors.yellow : Colors.black87,
          onBackground: isHighContrast ? Colors.yellow : Colors.black87,
          error: isHighContrast ? Colors.redAccent : Colors.red,
          onError: isHighContrast ? Colors.black : Colors.white,
          brightness: brightness,
        ),
        textTheme: Theme.of(context)
            .textTheme
            .apply(
              fontSizeFactor: _settings.fontSizeScale,
              fontFamily: _settings.dyslexiaFont ? 'OpenDyslexic' : null,
            )
            .copyWith(
              // Ensure body text respects high contrast if set
              bodyMedium: (brightness == Brightness.dark || isHighContrast)
                  ? Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isHighContrast ? Colors.yellow : Colors.white70,
                      )
                  : null,
              titleMedium: (brightness == Brightness.dark || isHighContrast)
                  ? Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: isHighContrast ? Colors.yellow : Colors.white,
                      )
                  : null,
            ),
        appBarTheme: AppBarTheme(
          backgroundColor: isHighContrast
              ? Colors.black
              : _settings.contrastMode == 'dark'
                  ? Colors.grey.shade900
                  : Colors.white,
          foregroundColor: isHighContrast ? Colors.yellow : Colors.black87,
          elevation: 1,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 18 * _settings.fontSizeScale,
            fontWeight: _settings.fontWeight,
            color: isHighContrast ? Colors.yellow : Colors.black87,
            letterSpacing: _settings.letterSpacing,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor: primaryColor,
            foregroundColor: isHighContrast ? Colors.black : Colors.white,
            textStyle: TextStyle(
              fontSize: 16 * _settings.fontSizeScale,
              fontWeight: _settings.fontWeight,
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
                color: isHighContrast ? Colors.yellow : Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            borderSide: BorderSide(color: primaryColor, width: 2),
          ),
          filled: true,
          fillColor: isHighContrast
              ? Colors.grey.shade900
              : _settings.contrastMode == 'dark'
                  ? Colors.grey.shade800
                  : Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          labelStyle: TextStyle(
            color: isHighContrast
                ? Colors.yellow
                : _settings.contrastMode == 'dark'
                    ? Colors.white70
                    : Colors.black,
            fontWeight: _settings.fontWeight,
          ),
          hintStyle: TextStyle(
            color: isHighContrast
                ? Colors.grey
                : _settings.contrastMode == 'dark'
                    ? Colors.grey.shade400
                    : Colors.grey.shade600,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 1,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
          ),
          color: isHighContrast
              ? Colors.grey.shade900
              : _settings.contrastMode == 'dark'
                  ? Colors.grey.shade800
                  : null,
        ),
        // Additional properties for accessibility
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: primaryColor,
          selectionColor: primaryColor.withOpacity(0.3),
        ),
      ),
      // Apply the color filter based on accessibility settings
      home: ColorFiltered(
        colorFilter: _getColorFilter(_settings.colorFilter),
        child: AccessibleRidePage(
          settings: _settings,
          updateSettings: updateSettings,
          resetSettings: resetSettings,
        ),
      ),
    );
  }

  // --- REFINED COLOR FILTER LOGIC ---
  ColorFilter _getColorFilter(String filter) {
    // This is a simplified way to apply color adjustments using ColorFilter.matrix
    const double r = 0.2126;
    const double g = 0.7152;
    const double b = 0.0722;

    switch (filter) {
      case 'monochrome':
        // Grayscale conversion matrix
        return const ColorFilter.matrix(<double>[
          r,
          g,
          b,
          0,
          0,
          r,
          g,
          b,
          0,
          0,
          r,
          g,
          b,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]);
      case 'lowSat':
        // Lower saturation by 50%
        const double sat = 0.5; // 50% saturation
        return const ColorFilter.matrix(<double>[
          (1 - sat) * r + sat,
          (1 - sat) * g,
          (1 - sat) * b,
          0,
          0,
          (1 - sat) * r,
          (1 - sat) * g + sat,
          (1 - sat) * b,
          0,
          0,
          (1 - sat) * r,
          (1 - sat) * g,
          (1 - sat) * b + sat,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]);
      case 'highSat':
        // Increase saturation by 50%
        const double sat = 1.5; // 150% saturation
        return const ColorFilter.matrix(<double>[
          (1 - sat) * r + sat,
          (1 - sat) * g,
          (1 - sat) * b,
          0,
          0,
          (1 - sat) * r,
          (1 - sat) * g + sat,
          (1 - sat) * b,
          0,
          0,
          (1 - sat) * r,
          (1 - sat) * g,
          (1 - sat) * b + sat,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]);
      default:
        // No filter
        return const ColorFilter.mode(Colors.transparent, BlendMode.srcOver);
    }
  }
}

// Global entry point
void main() {
  runApp(const MyAppWrapper());
}

// --- 4. ACCESSIBLE RIDE PAGE ---

class AccessibleRidePage extends StatefulWidget {
  final AccessibilitySettings settings;
  final Function(AccessibilitySettings) updateSettings;
  final VoidCallback resetSettings;

  const AccessibleRidePage({
    super.key,
    required this.settings,
    required this.updateSettings,
    required this.resetSettings,
  });

  @override
  State<AccessibleRidePage> createState() => _AccessibleRidePageState();
}

class _AccessibleRidePageState extends State<AccessibleRidePage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final pickupController = TextEditingController();
  final dropController = TextEditingController();
  final specialRequestsController = TextEditingController();

  bool ramps = false;
  bool speech = false;
  bool deaf = false;
  bool elderlyAssistance = false;

  String selectedVehicleType = 'Standard';
  String selectedRideType = 'Now';
  DateTime? scheduledTime;

  bool isLoading = false;
  String? rideConfirmation;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<String> vehicleTypes = ['Standard', 'Premium', 'Large Vehicle'];
  // Ride types use localized strings
  List<String> get rideTypes => [
        widget.settings.currentLocalization['rideNow'] ?? 'Now',
        widget.settings.currentLocalization['scheduleForLater'] ??
            'Schedule for Later',
      ];

  // For Big Cursor simulation and Reading Guide
  Offset cursorPosition = Offset.zero;

  @override
  void initState() {
    super.initState();
    selectedRideType = widget.settings.currentLocalization['rideNow'] ?? 'Now';

    _animationController = AnimationController(
      duration: widget.settings.stopAnimations
          ? Duration.zero
          : const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _animationController,
          curve: widget.settings.stopAnimations
              ? Curves.linear
              : Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant AccessibleRidePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Define localizedNow within this scope
    final localizedNow =
        widget.settings.currentLocalization['rideNow'] ?? 'Now';

    // Reset selectedRideType on language change if it was using a localized string
    if (selectedRideType != localizedNow &&
        selectedRideType !=
            widget.settings.currentLocalization['scheduleForLater']) {
      selectedRideType = localizedNow;
    }

    // Adjust animation duration if stopAnimations changes
    if (oldWidget.settings.stopAnimations != widget.settings.stopAnimations) {
      _animationController.duration = widget.settings.stopAnimations
          ? Duration.zero
          : const Duration(milliseconds: 800);
      _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
            parent: _animationController,
            curve: widget.settings.stopAnimations
                ? Curves.linear
                : Curves.easeInOut),
      );
    }
  }

  @override
  void dispose() {
    pickupController.dispose();
    dropController.dispose();
    specialRequestsController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  String? validateLocation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a location';
    }
    if (value.length < 3) {
      return 'Location must be at least 3 characters';
    }
    return null;
  }

  List<String> getAccessibilityFeatures() {
    final features = <String>[];
    if (ramps) features.add(widget.settings.currentLocalization['liftsRamps']!);
    if (speech) {
      features.add(widget.settings.currentLocalization['speechFriendly']!);
    }
    if (deaf) {
      features.add(widget.settings.currentLocalization['deafFriendly']!);
    }
    if (elderlyAssistance) {
      features.add(widget.settings.currentLocalization['elderlyAssistance']!);
    }
    return features;
  }

  Future<void> bookRide() async {
    if (!_formKey.currentState!.validate()) return;

    // --- Define localizedNow within this scope ---
    final localizedNow =
        widget.settings.currentLocalization['rideNow'] ?? 'Now';
    final scheduleKey =
        widget.settings.currentLocalization['scheduleForLater']!;
    final selectTimeError =
        widget.settings.currentLocalization['selectTimeError']!;

    if (selectedRideType == scheduleKey && scheduledTime == null) {
      _showSnackBar(selectTimeError, isError: true);
      return;
    }

    setState(() => isLoading = true);

    // Mock API call to keep the app functional
    final url = Uri.parse('http://192.168.18.218:5000/bookRide'); // Commented out to remove unused warning
    final body = { // Commented out to remove unused warning
      "pickup": pickupController.text,
      "drop": dropController.text,
      "vehicle": selectedVehicleType,
      "rideType": selectedRideType,
      "scheduledTime": selectedRideType == localizedNow ? null : scheduledTime.toString(),
      "accessibility": getAccessibilityFeatures(),
      "specialRequests": specialRequestsController.text,
    };

    // Simulated network delay
    await Future.delayed(const Duration(seconds: 1));

    // Simulate successful response for the demonstration
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
      }

      // MOCK DATA RESPONSE
      final data = {
        'message': widget.settings.currentLocalization['bookingConfirmed']!,
        'pickup': pickupController.text,
        'drop': dropController.text,
        'vehicle': selectedVehicleType,
        'rideType': selectedRideType,
        'scheduledTime': scheduledTime?.toString(),
        'accessibility': getAccessibilityFeatures(),
        'specialRequests': specialRequestsController.text,
        'driver': {
          'name': 'Ali Khan',
          'vehicle': 'Honda CR-V',
          'plate': '2B9 A402',
          'etaMinutes': 5,
        },
        'bookingId': 'ABC-12345-XYZ',
      };
      // END MOCK DATA

      final localizedScheduled =
          widget.settings.currentLocalization['scheduled'] ?? 'Scheduled:';
      final accessibilityList = (data['accessibility'] as List?) ?? [];
      final specialRequests = (data['specialRequests'] as String?) ?? '';

      // Extract driver data with a safe cast and null check
      final driverData = data['driver'] as Map<String, dynamic>?;

      setState(() {
        isLoading = false;

        // Build the Time string safely
        final timeString = data['rideType'] == localizedNow
            ? 'Immediately'
            : scheduledTime != null
                ? '$localizedScheduled ${_formatDateTime(scheduledTime!)}'
                : '$localizedScheduled Time Not Set';

        // Build the Driver string safely
        final driverString = driverData != null
            ? "\n👨‍✈️ Driver: ${driverData['name']} "
                "(${driverData['vehicle']} - ${driverData['plate']})\n"
                "⏳ ETA: ${driverData['etaMinutes']} min\n"
            : '\nDriver details pending...\n';

        rideConfirmation = "✅ ${data['message']}\n\n"
            "📍 From: ${data['pickup']}\n"
            "📍 To: ${data['drop']}\n"
            "🚗 Vehicle: ${data['vehicle']}\n"
            "⏰ Time: $timeString\n"
            "${accessibilityList.isNotEmpty ? '♿ Accessibility: ${accessibilityList.join(', ')}\n' : ''}"
            "${specialRequests.isNotEmpty ? '📝 Special Requests: $specialRequests\n' : ''}"
            "$driverString" // Insert the safe driver string

            "🆔 Booking ID: ${data['bookingId']}";
      });

      _animationController.forward(from: 0.0);
      HapticFeedback.lightImpact();
      _showSnackBar(widget.settings.currentLocalization['bookingSuccess']!,
          isError: false);
    } catch (e) {
      setState(() => isLoading = false);
      // _showSnackBar(
      //     '${widget.settings.currentLocalization['connectionError']} $e',
      //     isError: true);
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return "${dateTime.day}/${dateTime.month}/${dateTime.year} "
        "at ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
  }

  void _showSnackBar(String message, {required bool isError}) {
    // Determine appropriate text color for the snackbar based on contrast mode
    final bool isHighContrast = widget.settings.contrastMode == 'high';
    final Color textColor = isHighContrast
        ? Colors.black
        : widget.settings.contrastMode == 'dark'
            ? Colors.black
            : Colors.white;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            color: textColor,
            fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize! *
                widget.settings.fontSizeScale,
          ),
          textAlign: widget.settings.alignLeft,
          textScaleFactor: 1.0, // Already scaled by theme
        ),
        backgroundColor: isError
            ? (isHighContrast ? Colors.yellow : Colors.redAccent)
            : (isHighContrast ? Colors.greenAccent : Colors.green),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  Future<void> _selectDateTime() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(hours: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 7)),
    );

    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        // ignore: use_build_context_synchronously
        context: context,
        initialTime: TimeOfDay.fromDateTime(
          DateTime.now().add(const Duration(hours: 1)),
        ),
      );

      if (pickedTime != null) {
        setState(() {
          scheduledTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  Widget _buildLocationField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    final TextStyle? labelStyle =
        Theme.of(context).inputDecorationTheme.labelStyle?.copyWith(
              backgroundColor: widget.settings.highlightTitle
                  ? Colors.yellow.withOpacity(0.5)
                  : null,
              fontWeight: widget.settings.fontWeight,
              letterSpacing: widget.settings.letterSpacing,
            );

    return TextFormField(
      controller: controller,
      validator: validateLocation,
      textAlign: widget.settings.alignLeft,
      style: TextStyle(
        fontWeight: widget.settings.fontWeight,
        letterSpacing: widget.settings.letterSpacing,
        height: widget.settings.lineHeight,
      ),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(
          icon,
          color: Theme.of(context).inputDecorationTheme.prefixIconColor ??
              Colors.grey.shade600,
        ),
        labelStyle: labelStyle,
      ),
    );
  }

  Widget _buildAccessibilityChip({
    required String title,
    required bool isSelected,
    required ValueChanged<bool> onSelected,
    required IconData icon,
  }) {
    final bool isHighContrast = widget.settings.contrastMode == 'high';
    final Color selectedBg = isHighContrast ? Colors.yellow : pathaoRed;
    final Color selectedFg = isHighContrast ? Colors.black : Colors.white;
    final Color unselectedFg = isHighContrast ? Colors.yellow : Colors.black87;
    final Color unselectedBg = isHighContrast
        ? Colors.grey.shade900
        : widget.settings.contrastMode == 'dark'
            ? Colors.grey.shade800
            : Colors.white;
    final Color borderColor =
        isHighContrast ? Colors.yellow : Colors.grey.shade300;

    return FilterChip(
      label: Text(
        title,
        style: TextStyle(
          fontWeight: widget.settings.fontWeight,
          letterSpacing: widget.settings.letterSpacing,
        ),
      ),
      avatar: Icon(
        icon,
        size: 18 * widget.settings.fontSizeScale,
        color: isSelected ? selectedFg : unselectedFg,
      ),
      selected: isSelected,
      onSelected: onSelected,
      backgroundColor: unselectedBg,
      selectedColor: selectedBg,
      shape: StadiumBorder(side: BorderSide(color: borderColor)),
      labelStyle: TextStyle(
        color: isSelected ? selectedFg : unselectedFg,
        fontWeight: widget.settings.fontWeight,
      ),
      showCheckmark: false,
      pressElevation: 2,
    );
  }

  Widget _buildDropdown<T>({
    required T value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
  }) {
    final bool isHighContrast = widget.settings.contrastMode == 'high';
    final bool isDarkMode = widget.settings.contrastMode == 'dark';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isHighContrast
            ? Colors.grey.shade900
            : isDarkMode
                ? Colors.grey.shade800
                : Colors.white,
        border: Border.all(
            color: isHighContrast ? Colors.yellow : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          onChanged: onChanged,
          isExpanded: true,
          style: TextStyle(
            color: isHighContrast
                ? Colors.yellow
                : isDarkMode
                    ? Colors.white
                    : Colors.black,
            fontWeight: widget.settings.fontWeight,
            fontSize: 14 * widget.settings.fontSizeScale,
          ),
          dropdownColor: isHighContrast
              ? Colors.black
              : isDarkMode
                  ? Colors.grey.shade700
                  : Colors.white,
          items: items.map((T item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(
                item.toString(),
                textAlign: widget.settings.alignLeft,
                style: TextStyle(
                  fontWeight: widget.settings.fontWeight,
                  letterSpacing: widget.settings.letterSpacing,
                  color: isHighContrast
                      ? Colors.yellow
                      : isDarkMode
                          ? Colors.white
                          : Colors.black,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: widget.settings.fontWeight,
            color: Theme.of(context).colorScheme.onSurface,
            backgroundColor: widget.settings.highlightTitle
                ? Colors.yellow.withOpacity(0.5)
                : null,
            letterSpacing: widget.settings.letterSpacing,
          ),
    );
  }

  void _resetForm() {
    setState(() {
      rideConfirmation = null;
      _animationController.reset();
      pickupController.clear();
      dropController.clear();
      specialRequestsController.clear();
      ramps = false;
      speech = false;
      deaf = false;
      elderlyAssistance = false;
      selectedVehicleType = 'Standard';
      selectedRideType =
          widget.settings.currentLocalization['rideNow'] ?? 'Now';
      scheduledTime = null;
      _formKey.currentState?.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = widget.settings.currentLocalization;
    final bool isHighContrast = widget.settings.contrastMode == 'high';

    // Build the main UI with applied accessibility settings
    Widget mainContent = Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLocationField(
              controller: pickupController,
              label: loc['pickupLocation']!,
              icon: Icons.my_location,
            ),
            const SizedBox(height: 16),
            _buildLocationField(
              controller: dropController,
              label: loc['dropoffLocation']!,
              icon: Icons.location_on,
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(loc['ridePreferences']!),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildDropdown<String>(
                    value: selectedVehicleType,
                    items: vehicleTypes,
                    onChanged: (value) =>
                        setState(() => selectedVehicleType = value!),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildDropdown<String>(
                    value: selectedRideType,
                    items: rideTypes,
                    onChanged: (value) {
                      setState(() {
                        selectedRideType = value!;
                        if (value != loc['scheduleForLater']) {
                          scheduledTime = null;
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
            if (selectedRideType == loc['scheduleForLater']) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _selectDateTime,
                  icon: Icon(
                    Icons.calendar_today,
                    size: 20 * widget.settings.fontSizeScale,
                  ),
                  label: Text(
                    scheduledTime == null
                        ? loc['selectDateTime']!
                        : '${loc['scheduled']!} ${_formatDateTime(scheduledTime!)}',
                    style: TextStyle(
                      fontWeight: widget.settings.fontWeight,
                      letterSpacing: widget.settings.letterSpacing,
                    ),
                    textAlign: widget.settings.alignLeft,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            _buildSectionTitle(loc['accessibilityFeatures']!),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12.0,
              runSpacing: 8.0,
              children: [
                _buildAccessibilityChip(
                  title: loc['liftsRamps']!,
                  isSelected: ramps,
                  onSelected: (value) => setState(() => ramps = value),
                  icon: Icons.wheelchair_pickup,
                ),
                _buildAccessibilityChip(
                  title: loc['speechFriendly']!,
                  isSelected: speech,
                  onSelected: (value) => setState(() => speech = value),
                  icon: Icons.visibility_off,
                ),
                _buildAccessibilityChip(
                  title: loc['deafFriendly']!,
                  isSelected: deaf,
                  onSelected: (value) => setState(() => deaf = value),
                  icon: Icons.hearing_disabled,
                ),
                _buildAccessibilityChip(
                  title: loc['elderlyAssistance']!,
                  isSelected: elderlyAssistance,
                  onSelected: (value) =>
                      setState(() => elderlyAssistance = value),
                  icon: Icons.elderly,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(loc['specialRequests']!),
            const SizedBox(height: 12),
            TextFormField(
              controller: specialRequestsController,
              maxLines: 3,
              textAlign: widget.settings.alignLeft,
              style: TextStyle(
                fontWeight: widget.settings.fontWeight,
                letterSpacing: widget.settings.letterSpacing,
                height: widget.settings.lineHeight,
              ),
              decoration: InputDecoration(
                hintText: loc['hintText']!,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : bookRide,
                child: isLoading
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isHighContrast
                                    ? Colors.black
                                    : Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            loc['bookingRide']!,
                            style: TextStyle(
                              fontWeight: widget.settings.fontWeight,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        loc['bookRideButton']!,
                        style: TextStyle(
                          fontWeight: widget.settings.fontWeight,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 24),
            if (rideConfirmation != null)
              FadeTransition(
                opacity: _fadeAnimation,
                child: Card(
                  color: isHighContrast
                      ? Colors.black
                      : widget.settings.contrastMode == 'dark'
                          ? Colors.grey.shade700
                          : Colors.teal.shade50,
                  elevation: isHighContrast ? 4 : 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isHighContrast
                        ? const BorderSide(color: Colors.yellow, width: 2)
                        : BorderSide.none,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: isHighContrast
                                  ? Colors.yellow
                                  : Colors.teal.shade700,
                              size: 28 * widget.settings.fontSizeScale,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              loc['bookingConfirmed']!,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: isHighContrast
                                        ? Colors.yellow
                                        : Colors.teal.shade900,
                                    fontWeight: widget.settings.fontWeight,
                                    letterSpacing:
                                        widget.settings.letterSpacing,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isHighContrast
                                ? Colors.grey.shade900
                                : widget.settings.contrastMode == 'dark'
                                    ? Colors.grey.shade800
                                    : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: isHighContrast
                                ? Border.all(color: Colors.yellow)
                                : null,
                          ),
                          child: Text(
                            rideConfirmation!,
                            textAlign: widget.settings.alignLeft,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontFamily: widget.settings.dyslexiaFont
                                      ? 'OpenDyslexic'
                                      : 'monospace',
                                  height: widget.settings.lineHeight,
                                  fontWeight: widget.settings.fontWeight,
                                  letterSpacing: widget.settings.letterSpacing,
                                  color: isHighContrast
                                      ? Colors.yellow
                                      : widget.settings.contrastMode == 'dark'
                                          ? Colors.white
                                          : Colors.black,
                                ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _resetForm,
                                child: Text(
                                  loc['bookAnother']!,
                                  style: TextStyle(
                                    fontWeight: widget.settings.fontWeight,
                                    color: isHighContrast
                                        ? Colors.yellow
                                        : pathaoRed,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(text: rideConfirmation!),
                                  );
                                  _showSnackBar('Details copied!',
                                      isError: false);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isHighContrast
                                      ? Colors.yellow
                                      : Colors.teal.shade600,
                                  foregroundColor: isHighContrast
                                      ? Colors.black
                                      : Colors.white,
                                ),
                                child: Text(
                                  loc['share']!,
                                  style: TextStyle(
                                    fontWeight: widget.settings.fontWeight,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    // Apply link highlighting
    if (widget.settings.highlightLinks) {
      mainContent = DefaultTextStyle.merge(
        style: TextStyle(
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.solid,
          decorationColor: isHighContrast
              ? Colors.red
              : Colors.green, // Highlight color for links
          decorationThickness: 2.0 * widget.settings.fontSizeScale,
        ),
        child: mainContent,
      );
    }

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(loc['appTitle']!),
          ),
          body: mainContent,
        ),

        // Floating Accessibility Button
        Positioned(
          bottom: 20,
          right: 20,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Tooltip(
              message: loc['menuTitle']!,
              child: FloatingActionButton(
                backgroundColor: isHighContrast ? Colors.yellow : pathaoRed,
                foregroundColor: isHighContrast ? Colors.black : Colors.white,
                child: const Icon(Icons.accessibility_new),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AccessibilityPanel(
                      settings: widget.settings,
                      updateSettings: widget.updateSettings,
                      resetSettings: widget.resetSettings,
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        // --- UPDATED BIG CURSOR OVERLAY ---
        if (widget.settings.bigCursor)
          Positioned(
            left: cursorPosition.dx -
                (25 * widget.settings.fontSizeScale / 2), // Center cursor
            top: cursorPosition.dy -
                (25 * widget.settings.fontSizeScale / 2), // Center cursor
            child: Container(
              width:
                  25 * widget.settings.fontSizeScale, // Bigger cursor, scales
              height: 25 * widget.settings.fontSizeScale,
              decoration: BoxDecoration(
                color: isHighContrast
                    ? Colors.yellow
                    : Colors.black.withOpacity(0.7),
                shape: BoxShape.circle,
                border: Border.all(
                    color: isHighContrast ? Colors.red : Colors.white,
                    width: 2),
              ),
            ),
          ),

        // Track mouse movement for Big Cursor & Reading Guide
        IgnorePointer(
          child: MouseRegion(
            onHover: (details) {
              if (widget.settings.bigCursor || widget.settings.readingGuide) {
                setState(() => cursorPosition = details.position);
              }
            },
            child: Container(color: Colors.transparent),
          ),
        ),

        // --- RE-IMPLEMENTED READING GUIDE OVERLAY ---
        if (widget.settings.readingGuide)
          IgnorePointer(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double guideHeight = 40 *
                    widget.settings.fontSizeScale; // Height of the clear band
                final double topFadeHeight =
                    (cursorPosition.dy - guideHeight / 2)
                        .clamp(0, constraints.maxHeight);
                final double bottomFadeHeight = (constraints.maxHeight -
                        (cursorPosition.dy + guideHeight / 2))
                    .clamp(0, constraints.maxHeight);

                // Ensure the transparent window doesn't go out of bounds
                final double actualTop = cursorPosition.dy - guideHeight / 2;
                final double actualBottom = cursorPosition.dy + guideHeight / 2;

                return Stack(
                  children: [
                    // Top fading overlay
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: topFadeHeight,
                      child: Container(
                          color: isHighContrast
                              ? Colors.black.withOpacity(0.8)
                              : Colors.black.withOpacity(0.6)),
                    ),
                    // Bottom fading overlay
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      height: bottomFadeHeight,
                      child: Container(
                          color: isHighContrast
                              ? Colors.black.withOpacity(0.8)
                              : Colors.black.withOpacity(0.6)),
                    ),
                    // Highlighted line (only visible if contrast is on, or as a subtle border)
                    Positioned(
                      top: actualTop.clamp(
                          0, constraints.maxHeight - guideHeight),
                      left: 0,
                      right: 0,
                      height: guideHeight,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.symmetric(
                            horizontal: BorderSide(
                              color: isHighContrast
                                  ? Colors.yellow
                                  : Colors.transparent, // Highlight border
                              width: isHighContrast ? 2 : 0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }
}

// --- 5. FULL ACCESSIBILITY PANEL WIDGET ---

class AccessibilityPanel extends StatefulWidget {
  final AccessibilitySettings settings;
  final Function(AccessibilitySettings) updateSettings;
  final VoidCallback resetSettings;

  const AccessibilityPanel({
    super.key,
    required this.settings,
    required this.updateSettings,
    required this.resetSettings,
  });

  @override
  State<AccessibilityPanel> createState() => _AccessibilityPanelState();
}

class _AccessibilityPanelState extends State<AccessibilityPanel> {
  late AccessibilitySettings _tempSettings;

  @override
  void initState() {
    super.initState();
    // Create a mutable copy of the current settings
    _tempSettings = widget.settings.copyWith();
  }

  // Helper to build the main tiles
  Widget _buildMenuTile({
    required Widget icon,
    required String title,
    bool isSelected = false,
    VoidCallback? onTap,
    String? subtitle,
  }) {
    final bool isHighContrast = _tempSettings.contrastMode == 'high';
    final bool isDarkMode = _tempSettings.contrastMode == 'dark';

    final Color iconColor = isSelected
        ? (isHighContrast ? Colors.black : Colors.white)
        : (isHighContrast ? Colors.yellow : Colors.black87);
    final Color bgColor = isSelected
        ? (isHighContrast ? Colors.yellow : pathaoRed)
        : (isHighContrast
            ? Colors.grey.shade900
            : isDarkMode
                ? Colors.grey.shade800
                : Colors.white);
    final Color fgColor = isSelected
        ? (isHighContrast ? Colors.black : Colors.white)
        : (isHighContrast ? Colors.yellow : Colors.black87);
    final Color borderColor = isSelected
        ? (isHighContrast ? Colors.red : pathaoRed)
        : (isHighContrast ? Colors.yellow : Colors.grey.shade300);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconTheme(
              data: IconThemeData(
                  size: 28 * _tempSettings.fontSizeScale,
                  color: iconColor,
                  shadows: isSelected && isHighContrast
                      ? [const Shadow(color: Colors.black, blurRadius: 4)]
                      : null),
              child: icon,
            ),
            // The checkmark should not be a Positioned widget inside a Column without a Stack
            // For a simple checkmark, we can just add it as another text/icon after the title or remove it.
            // Removing for simplicity as it's not well-placed in the original.
            // if (isSelected)
            //   Icon(Icons.check_circle,
            //       size: 14 * _tempSettings.fontSizeScale,
            //       color: isHighContrast ? Colors.black : Colors.white),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12 * _tempSettings.fontSizeScale,
                fontWeight: _tempSettings.fontWeight,
                letterSpacing: _tempSettings.letterSpacing,
                color: fgColor,
              ),
            ),
            if (subtitle != null)
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10 * _tempSettings.fontSizeScale,
                  color: fgColor.withOpacity(0.7),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Helper for the Font Size buttons
  Widget _buildFontSizeButton({required IconData icon, VoidCallback? onTap}) {
    final bool isHighContrast = _tempSettings.contrastMode == 'high';
    return Container(
      width: 40 * _tempSettings.fontSizeScale,
      height: 40 * _tempSettings.fontSizeScale,
      decoration: BoxDecoration(
        color: pathaoBlue,
        shape: BoxShape.circle,
        border:
            isHighContrast ? Border.all(color: Colors.yellow, width: 2) : null,
      ),
      child: IconButton(
        icon: Icon(icon,
            color: isHighContrast ? Colors.black : Colors.white,
            size: 20 * _tempSettings.fontSizeScale),
        onPressed: onTap,
        padding: EdgeInsets.zero,
      ),
    );
  }

  // Content Adjustments Section
  Widget _buildContentAdjustments(BuildContext context, loc) {
    final bool isHighContrast = _tempSettings.contrastMode == 'high';
    final bool isDarkMode = _tempSettings.contrastMode == 'dark';
    final Color mainTextColor = isHighContrast
        ? Colors.yellow
        : isDarkMode
            ? Colors.white
            : Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          child: Text(
            loc['contentAdjustments']!,
            style: TextStyle(
              fontSize: 18 * _tempSettings.fontSizeScale,
              fontWeight: FontWeight.bold,
              color: mainTextColor,
            ),
          ),
        ),
        // Adjust Font Size Tile
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isHighContrast
                ? Colors.grey.shade900
                : isDarkMode
                    ? Colors.grey.shade800
                    : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: isHighContrast ? Colors.yellow : Colors.grey.shade300,
                width: 1),
          ),
          child: Column(
            children: [
              Text(
                loc['adjustFontSize']!,
                style: TextStyle(
                  fontSize: 14 * _tempSettings.fontSizeScale,
                  fontWeight: FontWeight.w600,
                  color: mainTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildFontSizeButton(
                    icon: Icons.remove,
                    onTap: () {
                      setState(() {
                        _tempSettings.fontSizeScale =
                            (_tempSettings.fontSizeScale - 0.1).clamp(0.8, 1.8);
                      });
                    },
                  ),
                  Text(
                    '${(_tempSettings.fontSizeScale * 100).round()}%',
                    style: TextStyle(
                      fontSize: 16 * _tempSettings.fontSizeScale,
                      fontWeight: _tempSettings.fontWeight,
                      color: mainTextColor,
                    ),
                  ),
                  _buildFontSizeButton(
                    icon: Icons.add,
                    onTap: () {
                      setState(() {
                        _tempSettings.fontSizeScale =
                            (_tempSettings.fontSizeScale + 0.1).clamp(0.8, 1.8);
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.0,
          children: [
            // Highlight Title
            _buildMenuTile(
              icon: const Text('T', style: TextStyle(fontSize: 24)),
              title: loc['highlightTitle']!,
              isSelected: _tempSettings.highlightTitle,
              onTap: () => setState(() =>
                  _tempSettings.highlightTitle = !_tempSettings.highlightTitle),
            ),
            // Highlight Links
            _buildMenuTile(
              icon: const Icon(Icons.link),
              title: loc['highlightLinks']!,
              isSelected: _tempSettings.highlightLinks,
              onTap: () => setState(() =>
                  _tempSettings.highlightLinks = !_tempSettings.highlightLinks),
            ),
            // Dyslexia Font
            _buildMenuTile(
              icon: const Text('Df', style: TextStyle(fontSize: 24)),
              title: loc['dyslexiaFont']!,
              isSelected: _tempSettings.dyslexiaFont,
              onTap: () => setState(() =>
                  _tempSettings.dyslexiaFont = !_tempSettings.dyslexiaFont),
            ),
            // Letter Spacing
            _buildMenuTile(
              icon: const Text('AV', style: TextStyle(fontSize: 24)),
              title: loc['letterSpacing']!,
              isSelected: _tempSettings.letterSpacing > 0,
              onTap: () {
                setState(() {
                  _tempSettings.letterSpacing =
                      _tempSettings.letterSpacing > 0 ? 0.0 : 2.0;
                });
              },
              subtitle: _tempSettings.letterSpacing > 0 ? 'ON' : 'OFF',
            ),
            // Line Height
            _buildMenuTile(
              icon: const Icon(Icons.height),
              title: loc['lineHeight']!,
              isSelected: _tempSettings.lineHeight > 1.5,
              onTap: () {
                setState(() {
                  _tempSettings.lineHeight =
                      _tempSettings.lineHeight > 1.5 ? 1.5 : 2.0;
                });
              },
              subtitle: _tempSettings.lineHeight > 1.5 ? 'ON' : 'OFF',
            ),
            // Font Weight
            _buildMenuTile(
              icon: const Icon(Icons.text_format),
              title: loc['fontWeight']!,
              isSelected: _tempSettings.fontWeight == FontWeight.bold,
              onTap: () {
                setState(() {
                  _tempSettings.fontWeight =
                      _tempSettings.fontWeight == FontWeight.bold
                          ? FontWeight.normal
                          : FontWeight.bold;
                });
              },
              subtitle: _tempSettings.fontWeight == FontWeight.bold
                  ? 'BOLD'
                  : 'NORMAL',
            ),
            // Align Left
            _buildMenuTile(
              icon: const Icon(Icons.format_align_left),
              title: loc['alignLeft']!,
              isSelected: _tempSettings.alignLeft == TextAlign.start,
              onTap: () {
                setState(() {
                  // Toggle between Align Left (start) and Justify (or center, for a clear change)
                  _tempSettings.alignLeft =
                      _tempSettings.alignLeft == TextAlign.start
                          ? TextAlign.justify
                          : TextAlign.start;
                });
              },
              subtitle: _tempSettings.alignLeft == TextAlign.start
                  ? 'LEFT'
                  : 'JUSTIFY',
            ),
            // Spacer/Placeholder to match 9-grid look
            _buildMenuTile(
              icon: const SizedBox(),
              title: '',
              onTap: null,
            ),
            _buildMenuTile(
              icon: const SizedBox(),
              title: '',
              onTap: null,
            ),
          ],
        ),
      ],
    );
  }

  // Color Adjustments Section
  Widget _buildColorAdjustments(BuildContext context, loc) {
    final bool isHighContrast = _tempSettings.contrastMode == 'high';
    final bool isDarkMode = _tempSettings.contrastMode == 'dark';
    final Color mainTextColor = isHighContrast
        ? Colors.yellow
        : isDarkMode
            ? Colors.white
            : Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 16),
          child: Text(
            loc['colourAdjustments']!,
            style: TextStyle(
              fontSize: 18 * _tempSettings.fontSizeScale,
              fontWeight: FontWeight.bold,
              color: mainTextColor,
            ),
          ),
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.0,
          children: [
            // Dark Contrast
            _buildMenuTile(
              icon: const Icon(Icons.dark_mode),
              title: loc['darkContrast']!,
              isSelected: _tempSettings.contrastMode == 'dark',
              onTap: () {
                setState(() {
                  _tempSettings.contrastMode =
                      _tempSettings.contrastMode == 'dark' ? 'none' : 'dark';
                });
              },
            ),
            // Light Contrast
            _buildMenuTile(
              icon: const Icon(Icons.wb_sunny),
              title: loc['lightContrast']!,
              isSelected: _tempSettings.contrastMode == 'light',
              onTap: () {
                setState(() {
                  _tempSettings.contrastMode =
                      _tempSettings.contrastMode == 'light' ? 'none' : 'light';
                });
              },
            ),
            // High Contrast
            _buildMenuTile(
              icon: const Icon(Icons.contrast),
              title: loc['highContrast']!,
              isSelected: _tempSettings.contrastMode == 'high',
              onTap: () {
                setState(() {
                  _tempSettings.contrastMode =
                      _tempSettings.contrastMode == 'high' ? 'none' : 'high';
                });
              },
            ),
            // High Saturation
            _buildMenuTile(
              icon: const Icon(Icons.water_drop),
              title: loc['highSaturation']!,
              isSelected: _tempSettings.colorFilter == 'highSat',
              onTap: () {
                setState(() {
                  _tempSettings.colorFilter =
                      _tempSettings.colorFilter == 'highSat'
                          ? 'none'
                          : 'highSat';
                });
              },
            ),
            // Low Saturation
            _buildMenuTile(
              icon: const Icon(Icons.water_drop_outlined),
              title: loc['lowSaturation']!,
              isSelected: _tempSettings.colorFilter == 'lowSat',
              onTap: () {
                setState(() {
                  _tempSettings.colorFilter =
                      _tempSettings.colorFilter == 'lowSat' ? 'none' : 'lowSat';
                });
              },
            ),
            // Monochrome
            _buildMenuTile(
              icon: const Icon(Icons.color_lens_outlined),
              title: loc['monochrome']!,
              isSelected: _tempSettings.colorFilter == 'monochrome',
              onTap: () {
                setState(() {
                  _tempSettings.colorFilter =
                      _tempSettings.colorFilter == 'monochrome'
                          ? 'none'
                          : 'monochrome';
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  // Navigation Adjustments Section
  Widget _buildNavigationAdjustments(BuildContext context, loc) {
    final bool isHighContrast = _tempSettings.contrastMode == 'high';
    final bool isDarkMode = _tempSettings.contrastMode == 'dark';
    final Color mainTextColor = isHighContrast
        ? Colors.yellow
        : isDarkMode
            ? Colors.white
            : Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 16),
          child: Text(
            loc['navigationAdjustments']!,
            style: TextStyle(
              fontSize: 18 * _tempSettings.fontSizeScale,
              fontWeight: FontWeight.bold,
              color: mainTextColor,
            ),
          ),
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.0,
          children: [
            // Reading Guide
            _buildMenuTile(
              icon: const Icon(Icons.menu_book),
              title: loc['readingGuide']!,
              isSelected: _tempSettings.readingGuide,
              onTap: () => setState(() =>
                  _tempSettings.readingGuide = !_tempSettings.readingGuide),
            ),
            // Stop Animations
            _buildMenuTile(
              icon: const Icon(Icons.stop_circle),
              title: loc['stopAnimations']!,
              isSelected: _tempSettings.stopAnimations,
              onTap: () => setState(() =>
                  _tempSettings.stopAnimations = !_tempSettings.stopAnimations),
            ),
            // Big Cursor
            _buildMenuTile(
              icon: const Icon(Icons.pan_tool),
              title: loc['bigCursor']!,
              isSelected: _tempSettings.bigCursor,
              onTap: () => setState(
                  () => _tempSettings.bigCursor = !_tempSettings.bigCursor),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = _tempSettings.currentLocalization;
    final bool isHighContrast = _tempSettings.contrastMode == 'high';

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: isHighContrast
          ? Colors.black
          : _tempSettings.contrastMode == 'dark'
              ? Colors.grey.shade900
              : Colors.white,
      child: Container(
        width: 400,
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: isHighContrast
              ? Border.all(color: Colors.yellow, width: 3)
              : null,
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: pathaoBlue,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                border: isHighContrast
                    ? Border.all(color: Colors.yellow, width: 2)
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.accessibility_new,
                      color: Colors.white, size: 28),
                  Text(
                    loc['menuTitle']!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20 * _tempSettings.fontSizeScale,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      // Apply Button (acts as refresh/save)
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.white),
                        onPressed: () {
                          widget.updateSettings(_tempSettings);
                          Navigator.of(context).pop();
                        },
                        tooltip: 'Apply Settings',
                      ),
                      // Close Button
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                        tooltip: 'Close Menu',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- UPDATED Language Selection ---
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Text(
                        loc['languageSelection']!,
                        style: TextStyle(
                          fontSize: 18 * _tempSettings.fontSizeScale,
                          fontWeight: FontWeight.bold,
                          color:
                              isHighContrast ? Colors.yellow : Colors.black87,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: isHighContrast
                            ? Colors.grey.shade900
                            : _tempSettings.contrastMode == 'dark'
                                ? Colors.grey.shade800
                                : Colors.white,
                        border: Border.all(
                            color: isHighContrast
                                ? Colors.yellow
                                : Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _tempSettings.languageCode,
                          icon: Icon(Icons.arrow_drop_down,
                              color: isHighContrast
                                  ? Colors.yellow
                                  : Colors.black54),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                _tempSettings.languageCode = newValue;
                              });
                            }
                          },
                          isExpanded: true,
                          style: TextStyle(
                            color: isHighContrast
                                ? Colors.yellow
                                : (_tempSettings.contrastMode == 'dark'
                                    ? Colors.white
                                    : Colors.black),
                            fontSize: 16 * _tempSettings.fontSizeScale,
                            fontWeight: _tempSettings.fontWeight,
                          ),
                          dropdownColor: isHighContrast
                              ? Colors.black
                              : (_tempSettings.contrastMode == 'dark'
                                  ? Colors.grey.shade700
                                  : Colors.white),
                          items: localizedStrings.keys
                              .map<DropdownMenuItem<String>>((String key) {
                            return DropdownMenuItem<String>(
                              value: key,
                              child: Text(
                                localizedStrings[key]!['language']!,
                                style: TextStyle(
                                  color: isHighContrast
                                      ? Colors.yellow
                                      : (_tempSettings.contrastMode == 'dark'
                                          ? Colors.white
                                          : Colors.black),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    // --- END Language Selection ---
                    const Divider(height: 32),
                    // Content Adjustments
                    _buildContentAdjustments(context, loc),
                    const Divider(height: 32),
                    // Color Adjustments
                    _buildColorAdjustments(context, loc),
                    const Divider(height: 32),
                    // Navigation Adjustments
                    _buildNavigationAdjustments(context, loc),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            // Reset Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    widget.resetSettings();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isHighContrast ? Colors.red : pathaoRed,
                    foregroundColor:
                        isHighContrast ? Colors.black : Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    loc['resetSettings']!,
                    style: TextStyle(
                      fontSize: 16 * _tempSettings.fontSizeScale,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            // AccessYes Branding (Mock)
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                'AccessYes by CookieYes',
                style: TextStyle(
                  fontSize: 10 * _tempSettings.fontSizeScale,
                  color: isHighContrast ? Colors.yellow : Colors.grey.shade600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
