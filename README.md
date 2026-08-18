# Voyage — Travel app (Flutter)

**Descripción**
- Aplicación de viajes UI-first construída en Flutter. Contiene pantallas de onboarding, login, registro, home y perfil. El objetivo es una interfaz moderna con componentes reutilizables y un design system centralizado.

**Autor**
- Jesús Cabrera — [Jesús Cabrera](https://www.linkedin.com/in/jes%C3%BAs-gregorio-cabrera-marin-09217928/)

**Capturas de pantalla**
Las imágenes del diseño están en `lib/pages/`.

- ![Pantalla 1](lib/pages/image1.png)
- ![Pantalla 2](lib/pages/image2.png)
- ![Pantalla 3](lib/pages/image3.png)
- ![Pantalla 4](lib/pages/image4.png)
- ![Pantalla 5](lib/pages/image5.png)
- ![Pantalla 6](lib/pages/image6.png)
- ![Pantalla 7](lib/pages/image7.png)

**Estructura relevante**
- `lib/main.dart` — punto de entrada de la app.
- `lib/theme/design_system.dart` — tokens de color, tipografías y `ThemeData`.
- `lib/screens/` — pantallas implementadas: `onboarding_screen.dart`, `onboarding_two.dart`, `login_screen.dart`, `register_screen.dart`, `home_screen.dart`, `profile_screen.dart`.
- `lib/pages/` — imágenes del diseño (usadas para el README y referencia de diseño).

**Dependencias principales**
- Flutter SDK (>=3.0)
- `google_fonts` (ya añadido en `pubspec.yaml`)

**Cómo ejecutar**
1. Asegúrate de tener Flutter instalado y configurado.
2. En la raíz del proyecto (donde está este README) ejecuta:

```bash
flutter pub get
flutter run
```

**Notas de diseño / implementación**
- El proyecto usa un `design_system.dart` para centralizar colores y tipografías.
- Navegación: `Navigator` con `MaterialPageRoute`; la pantalla de onboarding es la inicial.
- La UI contiene ejemplos de: carruseles horizontales, chips, tarjetas con imágenes, y bottom navigation bar.

**Próximos pasos sugeridos**
- Añadir persistencia para recordar si el usuario ya vio el onboarding (SharedPreferences).
- Conectar autenticación real (Firebase Auth o API propia).
- Mejorar accesibilidad y tests widget.

**Contacto**
- LinkedIn: [Jesús Cabrera](https://www.linkedin.com/in/jes%C3%BAs-gregorio-cabrera-marin-09217928/)

---

**Donaciones**
- Si quieres apoyar el desarrollo de esta app puedes hacer una donación vía PayPal: **ingjesuscabrera@gmail.com**


