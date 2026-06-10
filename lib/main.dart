import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}


// PALETA OTOÑAL


class AppColors {
  // Fondos
  static const Color background   = Color(0xFFF7F0E6); // crema cálido
  static const Color surface      = Color(0xFFFDFAF5); // blanco marfil
  static const Color cardBg       = Color(0xFFFFF8F0); // naranja muy pálido

  // Primarios
  static const Color terracotta   = Color(0xFFC1603A); // terracota principal
  static const Color sienna       = Color(0xFF9E4A28); // sienna oscuro
  static const Color ochre        = Color(0xFFD4922A); // ocre dorado
  static const Color rust         = Color(0xFFB54E2A); // óxido

  // Secundarios
  static const Color moss         = Color(0xFF6B7C5C); // verde musgo
  static const Color sage         = Color(0xFF8FA67A); // salvia
  static const Color warmGrey     = Color(0xFF9E8E7E); // gris cálido
  static const Color deepBrown    = Color(0xFF3D2B1F); // marrón profundo

  // Texto
  static const Color textPrimary  = Color(0xFF2C1A0E); // marrón muy oscuro
  static const Color textSecond   = Color(0xFF7A6555); // marrón medio
  static const Color textLight    = Color(0xFFAD9884); // marrón claro

  // Separador
  static const Color divider      = Color(0xFFE8D8C8);
}


// DATA MODEL


class TouristPlace {
  final String nombre;
  final String ubicacion;
  final String descripcion;
  final String imagen;
  final int favoritosIniciales;
  final String etiqueta;

  const TouristPlace({
    required this.nombre,
    required this.ubicacion,
    required this.descripcion,
    required this.imagen,
    required this.etiqueta,
    this.favoritosIniciales = 0,
  });
}

final List<TouristPlace> lugaresTouristicos = [
  TouristPlace(
    nombre: 'Machu Picchu',
    ubicacion: 'Cusco, Perú',
    etiqueta: 'Patrimonio UNESCO',
    descripcion:
        'Ciudad inca del siglo XV enclavada en los Andes a 2.430 m sobre el '
        'nivel del mar. Declarada Patrimonio de la Humanidad por la UNESCO en '
        '1983 y una de las Nuevas Siete Maravillas del Mundo, es el destino '
        'arqueológico más visitado de América del Sur.',
    imagen: 'images/machu_picchu.jpg',
    favoritosIniciales: 2847,
  ),
  TouristPlace(
    nombre: 'Torres del Paine',
    ubicacion: 'Magallanes, Chile',
    etiqueta: 'Parque Nacional',
    descripcion:
        'Parque Nacional de fama mundial con sus imponentes torres de granito '
        'que se elevan 2.500 m sobre las estepas patagónicas. Alberga glaciares, '
        'lagos turquesa y fauna única como pumas y guanacos.',
    imagen: 'images/torres_paine.jpg',
    favoritosIniciales: 1932,
  ),
  TouristPlace(
    nombre: 'Islas Galápagos',
    ubicacion: 'Ecuador',
    etiqueta: 'Biodiversidad única',
    descripcion:
        'Archipiélago volcánico del Pacífico que inspiró la teoría de la '
        'evolución de Charles Darwin. Sus ecosistemas únicos albergan tortugas '
        'gigantes, iguanas marinas y biodiversidad sin igual en el planeta.',
    imagen: 'images/galapagos.jpg',
    favoritosIniciales: 3104,
  ),
  TouristPlace(
    nombre: 'Cataratas del Iguazú',
    ubicacion: 'Argentina / Brasil',
    etiqueta: 'Maravilla natural',
    descripcion:
        'Sistema de 275 saltos de agua que se extiende casi 3 km a lo largo '
        'del río Iguazú. La Garganta del Diablo tiene 82 m de altura y es '
        'Patrimonio de la Humanidad en ambos países.',
    imagen: 'images/iguazu.jpg',
    favoritosIniciales: 2561,
  ),
  TouristPlace(
    nombre: 'Salar de Uyuni',
    ubicacion: 'Potosí, Bolivia',
    etiqueta: 'El mayor espejo',
    descripcion:
        'El salar más grande del mundo con 10.582 km² a 3.656 m de altitud. '
        'Durante lluvias se convierte en un espejo perfecto que refleja el '
        'cielo, creando paisajes surrealistas únicos.',
    imagen: 'images/uyuni.jpg',
    favoritosIniciales: 2218,
  ),
  TouristPlace(
    nombre: 'Cartagena de Indias',
    ubicacion: 'Bolívar, Colombia',
    etiqueta: 'Ciudad colonial',
    descripcion:
        'Ciudad amurallada del Caribe con arquitectura colonial del siglo XVI '
        'perfectamente conservada. Calles empedradas, plazas coloridas y '
        'balcones floridos la convierten en la joya turística de Colombia.',
    imagen: 'images/cartagena.jpg',
    favoritosIniciales: 1876,
  ),
  TouristPlace(
    nombre: 'Río de Janeiro',
    ubicacion: 'Río de Janeiro, Brasil',
    etiqueta: 'Ciudad maravilla',
    descripcion:
        'Famosa por el Cristo Redentor, el Pan de Azúcar y las playas de '
        'Copacabana e Ipanema. Su paisaje donde montañas y mar se abrazan fue '
        'declarado Patrimonio Cultural de la Humanidad por la UNESCO.',
    imagen: 'images/rio_de_janeiro.jpg',
    favoritosIniciales: 4023,
  ),
  TouristPlace(
    nombre: 'Valle Sagrado',
    ubicacion: 'Cusco, Perú',
    etiqueta: 'Imperio inca',
    descripcion:
        'Valle fértil del río Urubamba flanqueado por aldeas andinas y ruinas '
        'incas. Pisac y Ollantaytambo destacan por sus mercados artesanales y '
        'fortalezas. Corazón agrícola y espiritual del Imperio inca.',
    imagen: 'images/valle_sagrado.jpg',
    favoritosIniciales: 1543,
  ),
  TouristPlace(
    nombre: 'Glaciar Perito Moreno',
    ubicacion: 'Santa Cruz, Argentina',
    etiqueta: 'Glaciar vivo',
    descripcion:
        'Uno de los pocos glaciares del mundo que aún avanza. Sus 30 km de '
        'frente de hielo y 60 m de altura sobre el lago Argentine ofrecen '
        'uno de los espectáculos naturales más impresionantes del planeta.',
    imagen: 'images/perito_moreno.jpg',
    favoritosIniciales: 2190,
  ),
  TouristPlace(
    nombre: 'Ciudad de México',
    ubicacion: 'CDMX, México',
    etiqueta: 'Capital cultural',
    descripcion:
        'Construida sobre las ruinas de Tenochtitlán azteca. El Zócalo, '
        'Teotihuacán, los museos de Frida Kahlo y Antropología, y su '
        'gastronomía reconocida por la UNESCO la hacen inigualable.',
    imagen: 'images/ciudad_de_mexico.jpg',
    favoritosIniciales: 3387,
  ),
];

// APP


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Destinos Turísticos',
      theme: ThemeData(
        fontFamily: 'Georgia',
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.light(
          primary: AppColors.terracotta,
          secondary: AppColors.ochre,
          surface: AppColors.surface,
        ),
        useMaterial3: true,
        cardTheme: const CardTheme(
          color: AppColors.cardBg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        dividerColor: AppColors.divider,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.terracotta,
          foregroundColor: AppColors.surface,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.surface,
            letterSpacing: 0.5,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

// HOME PAGE


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Destinos Turisticos'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.sienna, AppColors.terracotta, AppColors.ochre],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _HeroSection(),
            const SizedBox(height: 28),
            _SectionHeader(title: 'Interactividad', icon: Icons.touch_app),
            const SizedBox(height: 16),
            const _TapBoxRow(),
            const SizedBox(height: 32),
            _SectionHeader(title: 'Destinos Turísticos', icon: Icons.explore),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  for (final lugar in lugaresTouristicos) ...[
                    TouristPlaceCard(lugar: lugar),
                    const SizedBox(height: 20),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// SECTION HEADER


class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 22,
            decoration: BoxDecoration(
              color: AppColors.terracotta,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Icon(icon, size: 20, color: AppColors.terracotta),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

// HERO SECTION

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withOpacity(0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageSection(image: 'images/lake.jpg'),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: _Chip(label: 'Destacado', color: AppColors.ochre),
          ),
          TitleSection(
            name: 'Oeschinen Lake Campground',
            location: 'Kandersteg, Switzerland',
            initialCount: 41,
            initialFavorited: true,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: ButtonSection(),
          ),
          const SizedBox(height: 8),
          TextSection(
            description:
                'Lake Oeschinen lies at the foot of the Blüemlisalp in the '
                'Bernese Alps. Situated 1,578 meters above sea level, it is '
                'one of the larger Alpine Lakes. A gondola ride from Kandersteg, '
                'followed by a half-hour walk through pastures and pine forest, '
                'leads you to the lake, which warms to 20 degrees Celsius in '
                'the summer.',
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

// IMAGE SECTION

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: double.infinity,
      height: 220,
      fit: BoxFit.cover,
    );
  }
}


// TITLE SECTION

class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
    this.initialCount = 0,
    this.initialFavorited = false,
  });

  final String name;
  final String location;
  final int initialCount;
  final bool initialFavorited;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 19,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        size: 14, color: AppColors.terracotta),
                    const SizedBox(width: 3),
                    Text(
                      location,
                      style: const TextStyle(
                        color: AppColors.textSecond,
                        fontSize: 13,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          FavoriteWidget(
            initialCount: initialCount,
            initialFavorited: initialFavorited,
          ),
        ],
      ),
    );
  }
}

// FAVORITE WIDGET


class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({
    super.key,
    this.initialCount = 0,
    this.initialFavorited = false,
  });

  final int initialCount;
  final bool initialFavorited;

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget>
    with SingleTickerProviderStateMixin {
  late bool _isFavorited;
  late int _favoriteCount;
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _isFavorited = widget.initialFavorited;
    _favoriteCount = widget.initialCount;
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.5), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.5, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isFavorited ? _favoriteCount-- : _favoriteCount++;
      _isFavorited = !_isFavorited;
    });
    _ctrl.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _isFavorited
            ? AppColors.terracotta.withOpacity(0.1)
            : AppColors.divider.withOpacity(0.5),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: _isFavorited
              ? AppColors.terracotta.withOpacity(0.3)
              : AppColors.divider,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ScaleTransition(
            scale: _scale,
            child: GestureDetector(
              onTap: _toggle,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  _isFavorited ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(_isFavorited),
                  color: _isFavorited
                      ? AppColors.terracotta
                      : AppColors.warmGrey,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 5),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -0.3),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            ),
            child: Text(
              '$_favoriteCount',
              key: ValueKey(_favoriteCount),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _isFavorited
                    ? AppColors.terracotta
                    : AppColors.warmGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// BUTTON SECTION


class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _ActionButton(icon: Icons.call,    label: 'CALL'),
        _ActionButton(icon: Icons.near_me, label: 'ROUTE'),
        _ActionButton(icon: Icons.share,   label: 'SHARE'),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.terracotta.withOpacity(0.10),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.terracotta.withOpacity(0.20),
              width: 1,
            ),
          ),
          child: Icon(icon, color: AppColors.terracotta, size: 22),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.terracotta,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }
}


// TEXT SECTION — expandible


class TextSection extends StatefulWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  State<TextSection> createState() => _TextSectionState();
}

class _TextSectionState extends State<TextSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedCrossFade(
            firstChild: Text(
              widget.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textSecond,
                fontSize: 14,
                height: 1.65,
              ),
            ),
            secondChild: Text(
              widget.description,
              style: const TextStyle(
                color: AppColors.textSecond,
                fontSize: 14,
                height: 1.65,
              ),
            ),
            crossFadeState:
                _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 260),
          ),
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _expanded ? 'Ver menos' : 'Ver más',
                    style: const TextStyle(
                      color: AppColors.terracotta,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.terracotta,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// CHIP decorativo


class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.35), width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}


// TAPBOX ROW


class _TapBoxRow extends StatelessWidget {
  const _TapBoxRow();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _TapBoxWrapper(label: 'Auto-gestionado', child: const TapboxA()),
          const SizedBox(width: 16),
          _TapBoxWrapper(label: 'Estado en padre', child: const ParentWidget()),
          const SizedBox(width: 16),
          _TapBoxWrapper(label: 'Estado mixto', child: const ParentWidgetC()),
        ],
      ),
    );
  }
}

class _TapBoxWrapper extends StatelessWidget {
  const _TapBoxWrapper({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: AppColors.divider, width: 1),
      ),
      child: Column(
        children: [
          child,
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecond,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// TAPBOX A — estado auto-gestionado


class TapboxA extends StatefulWidget {
  const TapboxA({super.key});

  @override
  State<TapboxA> createState() => _TapboxAState();
}

class _TapboxAState extends State<TapboxA> {
  bool _active = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _active = !_active),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          color: _active ? AppColors.terracotta : AppColors.divider,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            _active ? 'Activo' : 'Inactivo',
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}


// TAPBOX B — estado en padre


class TapboxB extends StatelessWidget {
  const TapboxB({super.key, required this.active, required this.onChanged});

  final bool active;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!active),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          color: active ? AppColors.moss : AppColors.divider,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            active ? 'Activo' : 'Inactivo',
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});

  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  bool _active = false;

  @override
  Widget build(BuildContext context) {
    return TapboxB(
      active: _active,
      onChanged: (v) => setState(() => _active = v),
    );
  }
}


// TAPBOX C — estado mixto


class TapboxC extends StatefulWidget {
  const TapboxC({super.key, required this.active, required this.onChanged});

  final bool active;
  final ValueChanged<bool> onChanged;

  @override
  State<TapboxC> createState() => _TapboxCState();
}

class _TapboxCState extends State<TapboxC> {
  bool _highlight = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _highlight = true),
      onTapUp: (_) => setState(() => _highlight = false),
      onTapCancel: () => setState(() => _highlight = false),
      onTap: () => widget.onChanged(!widget.active),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          color: widget.active ? AppColors.ochre : AppColors.divider,
          borderRadius: BorderRadius.circular(16),
          border: _highlight
              ? Border.all(color: AppColors.sienna, width: 4)
              : Border.all(color: Colors.transparent, width: 4),
        ),
        child: Center(
          child: Text(
            widget.active ? 'Activo' : 'Inactivo',
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class ParentWidgetC extends StatefulWidget {
  const ParentWidgetC({super.key});

  @override
  State<ParentWidgetC> createState() => _ParentWidgetCState();
}

class _ParentWidgetCState extends State<ParentWidgetC> {
  bool _active = false;

  @override
  Widget build(BuildContext context) {
    return TapboxC(
      active: _active,
      onChanged: (v) => setState(() => _active = v),
    );
  }
}

// TOURIST PLACE CARD


class TouristPlaceCard extends StatelessWidget {
  const TouristPlaceCard({super.key, required this.lugar});

  final TouristPlace lugar;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withOpacity(0.10),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: AppColors.divider, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            lugar.imagen,
            width: double.infinity,
            height: 210,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
            child: _Chip(label: lugar.etiqueta, color: AppColors.moss),
          ),
          TitleSection(
            name: lugar.nombre,
            location: lugar.ubicacion,
            initialCount: lugar.favoritosIniciales,
            initialFavorited: false,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Divider(color: AppColors.divider, height: 1),
          ),
          const SizedBox(height: 14),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: ButtonSection(),
          ),
          const SizedBox(height: 14),
          TextSection(description: lugar.descripcion),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}