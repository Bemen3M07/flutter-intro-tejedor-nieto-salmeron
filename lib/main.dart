import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MainApp());

/// --- Estado global mínimo con Notifiers (sin StatefulWidget) ---
final ValueNotifier<bool> showDart = ValueNotifier<bool>(true);
final ValueNotifier<String> query = ValueNotifier<String>('');

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diferencias con Java — Mini Enciclopedia',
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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Principals diferències amb Java'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Center(child: LegendPills()),
          ),
          SizedBox(width: 4),
          _DartJavaToggle(),
          SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          // Buscador sin controller, solo onChanged -> ValueNotifier
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Busca: const, generics, lambdas…',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onChanged: (txt) => query.value = txt,
            ),
          ),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: query,
              builder: (_, q, __) {
                final topics = allTopics
                    .where((t) =>
                        t.title.toLowerCase().contains(q.toLowerCase()) ||
                        t.summary.toLowerCase().contains(q.toLowerCase()))
                    .toList();
                if (topics.isEmpty) return const EmptyState();
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: topics.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => TopicTile(topic: topics[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class LegendPills extends StatelessWidget {
  const LegendPills({super.key});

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
      ],
    );
  }
}

class _DartJavaToggle extends StatelessWidget {
  const _DartJavaToggle();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: showDart,
      builder: (_, isDart, __) {
        return SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: true, label: Text('Dart')),
            ButtonSegment(value: false, label: Text('Java')),
          ],
          selected: {isDart},
          onSelectionChanged: (s) => showDart.value = s.first,
          style: const ButtonStyle(visualDensity: VisualDensity.compact),
        );
      },
    );
  }
}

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

/// ------ UI WIDGETS (solo Stateless) ------
class TopicTile extends StatelessWidget {
  final Topic topic;
  const TopicTile({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        leading: const Icon(Icons.menu_book),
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
                  children: const [
                    _DartJavaToggle(),
                    Spacer(),
                    _CopyButton(),
                  ],
                ),
                const SizedBox(height: 10),
                ValueListenableBuilder<bool>(
                  valueListenable: showDart,
                  builder: (_, isDart, __) => CodeBlock(
                    code: (isDart ? topic.dartCode : topic.javaCode).trimRight(),
                    language: isDart ? 'dart' : 'java',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyButton extends StatelessWidget {
  const _CopyButton();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: showDart,
      builder: (_, isDart, __) {
        return FilledButton.tonalIcon(
          onPressed: () {
            final text = isDart
                ? (_selectedTopic?.dartCode ?? '')
                : (_selectedTopic?.javaCode ?? '');
            if (text.isEmpty) return;
            Clipboard.setData(ClipboardData(text: text));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(isDart
                    ? 'Código Dart copiado'
                    : 'Código Java copiado'),
                behavior: SnackBarBehavior.floating,
                duration: const Duration(seconds: 2),
              ),
            );
          },
          icon: const Icon(Icons.copy_all),
          label: const Text('Copiar'),
        );
      },
    );
  }
}

// Truco sencillo para que el botón copiar sepa qué Topic está abierto
Topic? _selectedTopic;
class CodeBlock extends StatelessWidget {
  final String code;
  final String language;
  const CodeBlock({super.key, required this.code, required this.language});

  @override
  Widget build(BuildContext context) {
    // guarda una referencia al último TopicTile abierto mediante el contexto
    _selectedTopic ??=
        (context.findAncestorWidgetOfExactType<TopicTile>())?.topic;

    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.outlineVariant),
        gradient: LinearGradient(
          colors: [cs.surface, cs.surfaceVariant.withOpacity(.5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SelectionArea(
        child: Text(
          code,
          style: const TextStyle(
            fontFamily: 'monospace',
            height: 1.35,
            fontSize: 13.5,
          ),
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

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
        'Usa const cuando el valor es conocido en compile-time. final cuando el valor se conoce en runtime. En Java no existe const; final cubre ambos usos.',
    dartCode: '''
// Dart
const pi = 3.14159;        // compile-time constant
final fecha = DateTime.now(); // runtime, asignación única
''',
    javaCode: '''
// Java
final double PI = 3.14159;
final java.time.LocalDateTime fecha = java.time.LocalDateTime.now();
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
public class Util {}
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
java.util.List<String> lista = java.util.List.of("a","b");
''',
  ),
  Topic(
    title: 'Funciones fuera de clases',
    summary: 'En Dart puedes declarar funciones top-level; en Java, todo vive en clases.',
    tags: ['Concepto', 'Sintaxis'],
    details: 'Esto facilita utilidades y entry points simples. main() en Dart es top-level.',
    dartCode: '''
void log(String msg) => print(msg);
void main() { log('Hola'); }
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
    summary: 'Dart permite constructores abreviados con this.param en la firma.',
    tags: ['Sintaxis'],
    details: 'Para inicialización simple, Dart ahorra ruido y favorece const constructors.',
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
    summary: 'En Dart el new es opcional y se omite por convención; en Java es obligatorio.',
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
    summary: 'Dart soporta defaults en la firma. Java usa sobrecarga.',
    tags: ['Sintaxis', 'Concepto'],
    details: 'Evita múltiples constructores/métodos solo para defaults.',
    dartCode: '''
void saluda({String a='Hola', String b='mundo'}) {
  print('a b');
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
    summary: 'Dart permite parámetros con nombre en la llamada.',
    tags: ['Sintaxis'],
    details: 'Mejora la legibilidad y evita errores de orden.',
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
    summary: '{} para opcionales con nombre; [] para posicionales.',
    tags: ['Sintaxis'],
    details: 'Se prefieren {} por claridad.',
    dartCode: '''
void f(int x, [int y = 0]) {}
void g({int x = 0, int y = 0}) {}
''',
    javaCode: '''
// Java: sobrecarga o builder.
''',
  ),
  Topic(
    title: 'Parámetros de tipo función',
    summary: 'Dart acepta funciones/lambdas como parámetros de forma directa.',
    tags: ['Sintaxis', 'Concepto'],
    details: 'Puedes tiparlas con typedef o Function.',
    dartCode: '''
typedef BinOp = int Function(int a, int b);
int aplica(BinOp op, int a, int b) => op(a,b);
''',
    javaCode: '''
interface BinOp { int apply(int a, int b); }
int aplica(BinOp op, int a, int b){ return op.apply(a,b); }
''',
  ),
  Topic(
    title: 'Constructores con nombre',
    summary: 'Dart permite múltiples constructores con nombre.',
    tags: ['Sintaxis'],
    details: 'Expresa intención: Persona.desdeJson(), Punto.origen()…',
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
  static Punto origen(){ return new Punto(0,0); }
}
''',
  ),
  Topic(
    title: 'Guion bajo = privado',
    summary: 'En Dart, el prefijo _ hace privado a nivel de librería/archivo.',
    tags: ['Concepto', 'Sintaxis'],
    details: 'Visibilidad por convención del guion bajo.',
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
    summary: 'Objetos const se canonicalizan y pueden reutilizar instancia.',
    tags: ['Rendimiento', 'Concepto'],
    details: 'Menos allocs y comparaciones por identidad más baratas.',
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
    summary: 'Inicializa campos/super/assert antes del cuerpo con ":".',
    tags: ['Sintaxis'],
    details: 'Útil para finales y llamadas a super.',
    dartCode: '''
class A { final int x; A(this.x); }
class B extends A {
  final int y;
  B(int a, this.y) : super(a), assert(a>0);
}
''',
    javaCode: '''
// Java: this.x = ... y super(...) dentro del cuerpo.
''',
  ),
  Topic(
    title: 'Constructores sin cuerpo si solo inicializan',
    summary: 'Si todo se resuelve en la lista de init, el cuerpo {} es innecesario.',
    tags: ['Sintaxis'],
    details: 'Reduce ruido; ideal con inmutables y asserts.',
    dartCode: '''
class C {
  final int x;
  const C(this.x); // sin {}
}
''',
    javaCode: '''
class C {
  private final int x;
  C(int x){ this.x = x; }
}
''',
  ),
  Topic(
    title: 'Declaración de lambdas',
    summary: 'Sintaxis => concisa en Dart. En Java se usa ->.',
    tags: ['Sintaxis'],
    details: 'Una sola expresión en Dart usa “=> expr”.',
    dartCode: '''
(int a, int b) => a + b;
var doble = (int x) => x * 2;
''',
    javaCode: '''
(int a, int b) -> a + b;
java.util.function.Function<Integer,Integer> doble = x -> x * 2;
''',
  ),
  Topic(
    title: 'Paso de lambdas',
    summary: 'Pasar funciones como argumentos es directo en Dart y Java 8+.',
    tags: ['Concepto', 'Sintaxis'],
    details: 'APIs declarativas (map, where, sort…).',
    dartCode: '''
final xs = [1,2,3];
final ys = xs.map((x)=>x*2).toList();
''',
    javaCode: '''
var xs = java.util.List.of(1,2,3);
var ys = xs.stream().map(x -> x*2).toList();
''',
  ),
  Topic(
    title: 'Genéricos <T> (posición en la firma)',
    summary: 'En Dart el genérico puede ir a la derecha del nombre si afecta al retorno.',
    tags: ['Sintaxis', 'Concepto'],
    details: 'Ej.: T id<T>(T x) => x; También en clases y extensiones.',
    dartCode: '''
T identidad<T>(T x) => x;
List<T> duplicar<T>(T x) => [x,x];
''',
    javaCode: '''
<T> T identidad(T x){ return x; }
java.util.List<T> duplicar(T x){ return java.util.List.of(x,x); }
''',
  ),
];

