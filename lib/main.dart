import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
return MaterialApp(
  title: 'Diferencias con Java – Mini Enciclopedia',
  debugShowCheckedModeBanner: false,
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
    useMaterial3: true,
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),
  ),
  home: const HomePage(),
);

  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final TextEditingController _search = TextEditingController();
  bool showDart = true;

  @override
  Widget build(BuildContext context) {
    final topics = allTopics
        .where((t) =>
            t.title.toLowerCase().contains(_search.text.toLowerCase()) ||
            t.summary.toLowerCase().contains(_search.text.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Principals diferències amb Java'),
        actions: [
          const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Center(child: _Legend()),
          ),
          const SizedBox(width: 4),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('Dart')),
              ButtonSegment(value: false, label: Text('Java')),
            ],
            selected: {showDart},
            onSelectionChanged: (s) => setState(() => showDart = s.first),
            style: ButtonStyle(
              visualDensity: VisualDensity.compact,
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _search,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Busca: const, generics, lambdas…',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: topics.isEmpty
                ? const _EmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemBuilder: (_, i) =>
                        TopicTile(topic: topics[i], showDart: showDart),
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemCount: topics.length,
                  ),
          ),
        ],
=======
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Recuadros con información'),
          backgroundColor: Colors.blueAccent,
        ),
        body: const InfoCardsList(),
>>>>>>> 77da7ea405d6bb901ca07c894658ed13727959eb
      ),
    );
  }
}

<<<<<<< HEAD
class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    Widget pill(Color color, String text) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(.18),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: color.withOpacity(.38)),
          ),
          child: Text(text, style: TextStyle(color: color, fontSize: 12)),
        );

    return Wrap(
      spacing: 6,
      children: [
        pill(c.primary, 'Sintaxis'),
        pill(c.tertiary, 'Concepto'),
        pill(c.secondary, 'Rendimiento'),
=======
class InfoCardsList extends StatelessWidget {
  const InfoCardsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        InfoCard(
          icon: Icons.person,
          title: 'Usuario',
          description: 'Información del perfil del usuario actual.',
          color: Colors.blueAccent,
        ),
        InfoCard(
          icon: Icons.settings,
          title: 'Configuración',
          description: 'Ajustes y preferencias de la aplicación.',
          color: Colors.green,
        ),
        InfoCard(
          icon: Icons.notifications,
          title: 'Notificaciones',
          description: 'Mensajes y alertas importantes.',
          color: Colors.orange,
        ),
>>>>>>> 77da7ea405d6bb901ca07c894658ed13727959eb
      ],
    );
  }
}

<<<<<<< HEAD
/// ------ DATA MODEL ------

class Topic {
  final String title;
  final String summary;
  final List<String> tags; // Sintaxis / Concepto / Rendimiento
  final String details;
  final String dartCode;
  final String javaCode;

  const Topic({
    required this.title,
    required this.summary,
    required this.tags,
    required this.details,
    required this.dartCode,
    required this.javaCode,
  });
}

/// ------ UI WIDGETS ------

class TopicTile extends StatefulWidget {
  final Topic topic;
  final bool showDart;
  const TopicTile({super.key, required this.topic, required this.showDart});

  @override
  State<TopicTile> createState() => _TopicTileState();
}

class _TopicTileState extends State<TopicTile> {
  bool expanded = false;
  bool showDartLocal = true;

  @override
  void initState() {
    super.initState();
    showDartLocal = widget.showDart;
  }

  @override
  void didUpdateWidget(covariant TopicTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.showDart != widget.showDart) {
      showDartLocal = widget.showDart;
    }
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.topic;
    final scheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: false,
        onExpansionChanged: (v) => setState(() => expanded = v),
        leading: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Icon(
            expanded ? Icons.menu_book : Icons.school,
            key: ValueKey(expanded),
          ),
        ),
        title: Text(topic.title,
            style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Wrap(
            spacing: 6,
            runSpacing: -8,
            children: [
              for (final t in topic.tags)
                Chip(
                  label: Text(t),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide(
                    color: t == 'Rendimiento'
                        ? scheme.secondary.withOpacity(.5)
                        : t == 'Sintaxis'
                            ? scheme.primary.withOpacity(.5)
                            : scheme.tertiary.withOpacity(.5),
                  ),
                ),
            ],
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(topic.summary,
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(topic.details, textAlign: TextAlign.justify),
                const SizedBox(height: 12),
                Row(
                  children: [
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: true, label: Text('Dart')),
                        ButtonSegment(value: false, label: Text('Java')),
                      ],
                      selected: {showDartLocal},
                      onSelectionChanged: (s) =>
                          setState(() => showDartLocal = s.first),
                    ),
                    const Spacer(),
                    FilledButton.tonalIcon(
                      onPressed: () {
                        final text =
                            showDartLocal ? topic.dartCode : topic.javaCode;
                        Clipboard.setData(ClipboardData(text: text));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(showDartLocal
                                ? 'Código Dart copiado'
                                : 'Código Java copiado'),
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.copy_all),
                      label: const Text('Copiar'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _CodeBlock(
                  code: showDartLocal ? topic.dartCode : topic.javaCode,
                  language: showDartLocal ? 'dart' : 'java',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeBlock extends StatelessWidget {
  final String code;
  final String language;
  const _CodeBlock({required this.code, required this.language});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.outlineVariant),
        gradient: LinearGradient(
          colors: [
            cs.surface,
            cs.surfaceVariant.withOpacity(.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SelectionArea(
        child: Text(
          code.trimRight(),
          style: const TextStyle(
            fontFamily: 'monospace',
            height: 1.35,
            fontSize: 13.5,
          ),
=======
class InfoCard extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String description;
  final Color color;

  const InfoCard({
    super.key,
    this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
>>>>>>> 77da7ea405d6bb901ca07c894658ed13727959eb
        ),
      ),
    );
  }
}
<<<<<<< HEAD

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.travel_explore, size: 48, color: c.primary),
          const SizedBox(height: 8),
          Text('Sin resultados',
              style:
                  Theme.of(context).textTheme.titleMedium?.copyWith(color: c.primary)),
          const SizedBox(height: 4),
          const Text('Prueba con: “const”, “lambdas”, “generics”…'),
        ],
      ),
    );
  }
}

/// ------ TOPICS (todo lo de la diapositiva) ------

const allTopics = <Topic>[
  Topic(
    title: 'const vs final',
    summary:
        'En Dart, const es inmutable en compilación; final es asignación única en ejecución. En Java se usa final para ambos casos.',
    tags: ['Sintaxis', 'Concepto'],
    details:
        'Usa const cuando el valor es conocido en compile-time (p. ej. literales). final cuando el valor se conoce en runtime (p. ej. DateTime.now()). En Java no existe const; final cubre ambos usos.',
    dartCode: '''
// Dart
const pi = 3.14159;        // compile-time constant
final fecha = DateTime.now(); // runtime, asignación única
''',
    javaCode: '''
// Java
final double PI = 3.14159;
final LocalDateTime fecha = LocalDateTime.now(); // asignación única
''',
  ),
  Topic(
    title: 'library vs package',
    summary:
        'Java organiza con package; Dart usa library (implícita por archivo) y paquetes como unidad de distribución.',
    tags: ['Concepto'],
    details:
        'En Dart cada archivo es parte de una library; puedes declarar library explícita si quieres. Los “packages” de Dart son colecciones de libraries publicadas (pub.dev).',
    dartCode: '''
// Dart
// library mi_lib; // opcional
// part 'otra_parte.dart';
''',
    javaCode: '''
// Java
package com.ejemplo.milib;
public class Util {...}
''',
  ),
  Topic(
    title: 'Inferencia de tipos',
    summary:
        'Dart puede inferir tipos (var, final) mientras que en Java suele declararse explícitamente (var existe desde Java 10).',
    tags: ['Sintaxis'],
    details:
        'La inferencia no cambia el tipo estático: var x = 3 => x es int. Usa explicitud cuando ayude a la legibilidad.',
    dartCode: '''
var x = 3;        // int
final lista = <String>['a','b']; // List<String>
''',
    javaCode: '''
var x = 3; // Java 10+
List<String> lista = List.of(List.of("a","b"));
''',
  ),
  Topic(
    title: 'Funciones fuera de clases',
    summary:
        'En Dart puedes declarar funciones top-level; en Java, todo debe vivir en clases.',
    tags: ['Concepto', 'Sintaxis'],
    details:
        'Esto facilita utilidades y entry points simples. main() en Dart es una función top-level.',
    dartCode: '''
void log(String msg) => print(msg);

void main() {
  log('Hola');
}
''',
    javaCode: '''
public class App {
  static void log(String msg){ System.out.println(msg); }
  public static void main(String[] args){ log("Hola"); }
}
''',
  ),
  Topic(
    title: 'Constructores sin llaves',
    summary:
        'Dart permite constructores abreviados con this.param en la firma; Java requiere bloque de código.',
    tags: ['Sintaxis'],
    details:
        'Para casos de inicialización simple, Dart ahorra ruido y favorece inmutabilidad con const constructors.',
    dartCode: '''
class Persona {
  final String nombre;
  const Persona(this.nombre); // sin cuerpo
}
''',
    javaCode: '''
class Persona {
  private final String nombre;
  Persona(String nombre) { this.nombre = nombre; }
}
''',
  ),
  Topic(
    title: 'Sin palabra clave new',
    summary:
        'En Dart el new es opcional y se omite por convención. En Java es obligatorio.',
    tags: ['Sintaxis'],
    details: 'Menos ruido visual al instanciar.',
    dartCode: '''
final p = Persona('Ana'); // sin 'new'
''',
    javaCode: '''
Persona p = new Persona("Ana");
''',
  ),
  Topic(
    title: 'Parámetros con valores por defecto',
    summary:
        'Dart soporta valores por defecto en la firma. Java no (usa sobrecarga).',
    tags: ['Sintaxis', 'Concepto'],
    details:
        'Evita múltiples constructores/métodos solo para defaults. Úsalo con named params preferentemente.',
    dartCode: '''
void saluda({String a='Hola', String b='mundo'}) {
  print('a y b');
}
''',
    javaCode: '''
void saluda(){ saluda("Hola","mundo"); }
void saluda(String a){ saluda(a,"mundo"); }
void saluda(String a, String b){ System.out.println(a+" "+b); }
''',
  ),
  Topic(
    title: 'Parámetros "named" (desordenados)',
    summary:
        'Dart permite parámetros con nombre en la llamada. Java no de forma nativa.',
    tags: ['Sintaxis'],
    details:
        'Mejora la legibilidad y evita errores de orden. Útiles con muchos opcionales.',
    dartCode: '''
void crearUsuario({required String nombre, int edad = 0}) {}
crearUsuario(edad: 20, nombre: 'Joan');
''',
    javaCode: '''
// Java: patrón builder para simular named/optional
Usuario u = new Usuario.Builder().nombre("Joan").edad(20).build();
''',
  ),
  Topic(
    title: 'Parámetros opcionales {} y []',
    summary:
        '{} para opcionales con nombre; [] para opcionales posicionales.',
    tags: ['Sintaxis'],
    details:
        'Hoy se prefieren {} por claridad. [] son útiles en helpers cortos.',
    dartCode: '''
void f(int x, [int y = 0]) {}
void g({int x = 0, int y = 0}) {}
''',
    javaCode: '''
// Java: de nuevo, sobrecarga o builder.
''',
  ),
  Topic(
    title: 'Parámetros de tipo función',
    summary:
        'Dart acepta funciones/lambdas como parámetros de forma directa.',
    tags: ['Sintaxis', 'Concepto'],
    details:
        'Puedes tiparlas con typedef o Function. Preferir firmas explícitas.',
    dartCode: '''
typedef BinOp = int Function(int a, int b);
int aplica(BinOp op, int a, int b) => op(a,b);
''',
    javaCode: '''
// Java 8+ con interfaces funcionales
interface BinOp { int apply(int a, int b); }
int aplica(BinOp op, int a, int b){ return op.apply(a,b); }
''',
  ),
  Topic(
    title: 'Constructores con nombre',
    summary:
        'Dart permite múltiples constructores con nombre. Java usa sobrecarga.',
    tags: ['Sintaxis'],
    details:
        'Hace explícita la intención: Persona.desdeJson(), Punto.origen(), etc.',
    dartCode: '''
class Punto {
  final int x, y;
  const Punto(this.x, this.y);
  const Punto.origen() : x = 0, y = 0;
}
''',
    javaCode: '''
class Punto {
  private final int x, y;
  Punto(int x, int y){ this.x=x; this.y=y; }
  static Punto origen(){ return new Punto(0,0); } // fábrica estática
}
''',
  ),
  Topic(
    title: 'Guion bajo = privado',
    summary:
        'En Dart, el prefijo _ hace privado a nivel de librería/archivo.',
    tags: ['Concepto', 'Sintaxis'],
    details:
        'No existe protected/public por palabra clave dentro del archivo; visibilidad por convención del guion bajo.',
    dartCode: '''
class _Interna {}
final _cache = <String,Object?>{};
''',
    javaCode: '''
// Java usa public/private/protected/package-private con palabras clave.
''',
  ),
  Topic(
    title: 'const mejora rendimiento',
    summary:
        'Objetos const se canonicalizan y pueden reutilizar instancia.',
    tags: ['Rendimiento', 'Concepto'],
    details:
        'Menos allocs y comparaciones por identidad más baratas. Úsalo en widgets inmutables y estructuras fijas.',
    dartCode: '''
const xs = [1,2,3];
const w = Text('Hola'); // Flutter: widget const
''',
    javaCode: '''
// Java no tiene const; usa final y objetos inmutables/manual pooling.
''',
  ),
  Topic(
    title: 'Listas de inicialización (:) en constructores',
    summary:
        'En Dart, tras los paréntesis del constructor puedes inicializar antes del cuerpo con ":"',
    tags: ['Sintaxis'],
    details:
        'Útil para inicializar finales, llamar super, assert, y factories redirect.',
    dartCode: '''
class A { final int x; A(this.x); }
class B extends A {
  final int y;
  B(int a, this.y) : super(a), assert(a>0);
}
''',
    javaCode: '''
// Java: usar this.x = ... y super(...) dentro del cuerpo/primera línea.
''',
  ),
  Topic(
    title: 'Constructores sin cuerpo si solo inicializan',
    summary:
        'Si todo se resuelve en la lista de init, el cuerpo {} es innecesario.',
    tags: ['Sintaxis'],
    details:
        'Reduce ruido; ideal con inmutables y asserts.',
    dartCode: '''
class C {
  final int x;
  const C(this.x); // sin {}
}
''',
    javaCode: '''
class C {
  private final int x;
  C(int x){ this.x = x; } // requiere {}
}
''',
  ),
  Topic(
    title: 'Declaración de lambdas',
    summary:
        'Sintaxis => concisa en Dart. En Java se usa ->.',
    tags: ['Sintaxis'],
    details:
        'Las de una sola expresión en Dart usan “=> expr”.',
    dartCode: '''
(int a, int b) => a + b;
var doble = (int x) => x * 2;
''',
    javaCode: '''
(int a, int b) -> a + b;
Function<Integer,Integer> doble = x -> x * 2;
''',
  ),
  Topic(
    title: 'Paso de lambdas',
    summary:
        'Pasar funciones como argumentos es directo en Dart y Java 8+.',
    tags: ['Concepto', 'Sintaxis'],
    details:
        'Favorece APIs declarativas (map, where, sort…).',
    dartCode: '''
final xs = [1,2,3];
final ys = xs.map((x)=>x*2).toList();
''',
    javaCode: '''
var xs = List.of(List.of(1,2,3));
var ys = xs.stream().map(x -> x*2).toList();
''',
  ),
  Topic(
    title: 'Genéricos <T> (posición en la firma)',
    summary:
        'En Dart puedes declarar el parámetro genérico a la derecha del nombre de la función si afecta al retorno.',
    tags: ['Sintaxis', 'Concepto'],
    details:
        'Ej.: T id<T>(T x) => x; También existen genéricos en clases y extensiones.',
    dartCode: '''
T identidad<T>(T x) => x;
List<T> duplicar<T>(T x) => [x,x];
''',
    javaCode: '''
// Java: genéricos similares, con sintaxis en la izquierda
<T> T identidad(T x){ return x; }
List<T> duplicar(T x){ return List.of(List.of(x,x)); }
''',
  ),
];

=======
>>>>>>> 77da7ea405d6bb901ca07c894658ed13727959eb
