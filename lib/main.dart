// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:recipe_tools/features/ingredients/presentation/pages/list_ingredients_screen.dart';
import 'package:recipe_tools/features/recipes/presentation/pages/list_recipes_screen.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/models/ingredient_hive.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/models/ingredient_pricing_hive.dart';
import 'package:recipe_tools/features/recipes/data/storage/hive/models/recipe_ingredient_hive.dart';
import 'features/recipes/data/storage/hive/models/recipe_hive.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  registerHiveAdapters();

  runApp(ProviderScope(child: const MyApp()));
}

registerHiveAdapters() {
  Hive.registerAdapter(RecipeHiveAdapter());
  Hive.registerAdapter(RecipeIngredientHiveAdapter());
  Hive.registerAdapter(IngredientHiveAdapter());
  Hive.registerAdapter(IngredientPricingHiveAdapter());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<StatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeData buildTheme(Brightness b) {
    const borderRadius = 4.0;

    final isBright = b == Brightness.light;

    final scheme = ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(255, 255, 185, 249),
      brightness: b,
      dynamicSchemeVariant: DynamicSchemeVariant.fruitSalad,
      surface: isBright
          ? Colors.grey.shade100
          : const Color.fromARGB(255, 23, 23, 24),
    );

    final inputTheme = InputDecorationTheme(
      filled: true,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
    );

    return ThemeData(
      scaffoldBackgroundColor: scheme.surface,
      inputDecorationTheme: inputTheme,
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: inputTheme,
      ),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(borderRadius),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerHigh,
        overlayColor: WidgetStateColor.transparent,
        indicatorColor: Colors.transparent,
      ),
      colorScheme: scheme,
    );
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: _themeMode,
      home: NavigationExample(themeMode: _themeMode, toggleTheme: _toggleTheme),
    );
  }
}

class NavigationExample extends StatefulWidget {
  final ThemeMode themeMode;
  final void Function() toggleTheme;

  const NavigationExample({
    super.key,
    required this.themeMode,
    required this.toggleTheme,
  });

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentPageIndex,
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },

        destinations: <Widget>[
          NavigationDestination(
            icon: FaIcon(
              FontAwesomeIcons.carrot,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            selectedIcon: FaIcon(
              FontAwesomeIcons.carrot,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: 'Ingredients',
          ),
          NavigationDestination(
            icon: FaIcon(
              FontAwesomeIcons.book,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            selectedIcon: FaIcon(
              FontAwesomeIcons.book,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: 'Recipes',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.explore_outlined,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            selectedIcon: Icon(
              Icons.explore,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: 'Explore',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () {
          widget.toggleTheme();
        },
        child: Icon(
          widget.themeMode == ThemeMode.dark
              ? Icons.light_mode
              : Icons.dark_mode,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      body: [
        ListIngredientsScreen(),
        ListRecipesScreen(),
        Scaffold(),
      ][currentPageIndex],
    );
  }
}
