import 'package:flutter/material.dart';

void main() => runApp(const AzkarApp());

class AzkarApp extends StatefulWidget {
  const AzkarApp({super.key});

  @override
  State<AzkarApp> createState() => _AzkarAppState();
}

class _AzkarAppState extends State<AzkarApp> {
  bool darkMode = false;

  void toggleDarkMode(bool value) {
    setState(() {
      darkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أذكاري',
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.light,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF4FAF8),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(22)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          height: 70,
          elevation: 8,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFF0D1715),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(22)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF17231F),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          height: 70,
          elevation: 8,
        ),
      ),
      home: HomePage(
        darkMode: darkMode,
        onDarkModeChanged: toggleDarkMode,
      ),
    );
  }
}

class Zikr {
  final String text;
  final int target;
  int count;
  bool favorite;

  Zikr(this.text, {this.target = 1, this.count = 0, this.favorite = false});
}

final List<Map<String, dynamic>> sections = [
  {
    'title': 'أذكار الصباح',
    'icon': Icons.wb_sunny_rounded,
    'items': [
      ['أصبحنا وأصبح الملك لله، والحمد لله.', 1],
      ['اللهم بك أصبحنا وبك أمسينا وبك نحيا وبك نموت وإليك النشور.', 1],
      ['رضيت بالله ربًا وبالإسلام دينًا وبمحمد ﷺ نبيًا.', 3],
      ['حسبي الله لا إله إلا هو عليه توكلت وهو رب العرش العظيم.', 7],
      ['سبحان الله وبحمده.', 100],

      ['اللهم إني أسألك العفو والعافية في الدنيا والآخرة.', 1],
      ['بسم الله الذي لا يضر مع اسمه شيء في الأرض ولا في السماء وهو السميع العليم.', 3],
      ['أعوذ بكلمات الله التامات من شر ما خلق.', 3],
      ['اللهم عافني في بدني، اللهم عافني في سمعي، اللهم عافني في بصري، لا إله إلا أنت.', 3],
      ['يا حي يا قيوم برحمتك أستغيث، أصلح لي شأني كله.', 1],
      ['رضيت بالله ربًا، وبالإسلام دينًا، وبمحمد ﷺ رسولًا.', 3],
      ['سورة الإخلاص.', 3],
      ['سورة الفلق.', 3],
      ['سورة الناس.', 3],
      ['آية الكرسي.', 1],
      ['اللهم إني أعوذ بك من الهم والحزن والعجز والكسل.', 1],
      ['اللهم إني أسألك علمًا نافعًا ورزقًا طيبًا وعملًا متقبلًا.', 1],
      ['اللهم فاطر السماوات والأرض عالم الغيب والشهادة، أعوذ بك من شر نفسي.', 1],
      ['اللهم إني أعوذ بك من الكفر والفقر وعذاب القبر.', 3],
      ['اللهم بك أصبحنا وبك أمسينا وبك نحيا وبك نموت وإليك النشور.', 1],
    ],
  },
  {
    'title': 'أذكار المساء',
    'icon': Icons.nightlight_round,
    'items': [
      ['أمسينا وأمسى الملك لله، والحمد لله.', 1],
      ['اللهم بك أمسينا وبك أصبحنا وبك نحيا وبك نموت وإليك المصير.', 1],
      ['رضيت بالله ربًا وبالإسلام دينًا وبمحمد ﷺ نبيًا.', 3],
      ['أعوذ بكلمات الله التامات من شر ما خلق.', 3],
      ['سبحان الله وبحمده.', 100],

      ['اللهم إني أسألك العفو والعافية في الدنيا والآخرة.', 1],
      ['بسم الله الذي لا يضر مع اسمه شيء في الأرض ولا في السماء وهو السميع العليم.', 3],
      ['أعوذ بكلمات الله التامات من شر ما خلق.', 3],
      ['اللهم عافني في بدني، اللهم عافني في سمعي، اللهم عافني في بصري، لا إله إلا أنت.', 3],
      ['يا حي يا قيوم برحمتك أستغيث، أصلح لي شأني كله.', 1],
      ['رضيت بالله ربًا، وبالإسلام دينًا، وبمحمد ﷺ رسولًا.', 3],
      ['سورة الإخلاص.', 3],
      ['سورة الفلق.', 3],
      ['سورة الناس.', 3],
      ['آية الكرسي.', 1],
      ['اللهم إني أعوذ بك من الهم والحزن والعجز والكسل.', 1],
      ['اللهم فاطر السماوات والأرض عالم الغيب والشهادة، أعوذ بك من شر نفسي.', 1],
      ['اللهم إني أعوذ بك من الكفر والفقر وعذاب القبر.', 3],
      ['أستغفر الله وأتوب إليه.', 3],
      ['اللهم أنت ربي لا إله إلا أنت، خلقتني وأنا عبدك.', 1],
    ],
  },
  {
    'title': 'أذكار بعد الصلاة',
    'icon': Icons.mosque_rounded,
    'items': [
      ['أستغفر الله.', 3],
      ['اللهم أنت السلام ومنك السلام تباركت يا ذا الجلال والإكرام.', 1],
      ['سبحان الله.', 33],
      ['الحمد لله.', 33],
      ['الله أكبر.', 34],

      ['اللهم أعني على ذكرك وشكرك وحسن عبادتك.', 1],
      ['لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير.', 10],
      ['اللهم لا مانع لما أعطيت، ولا معطي لما منعت.', 1],
      ['سبحان الله والحمد لله والله أكبر.', 33],
      ['لا إله إلا الله وحده لا شريك له.', 1],
      ['اللهم اغفر لي ذنوبي وخطاياي كلها.', 1],
      ['رب اغفر لي وتب علي إنك أنت التواب الرحيم.', 1],
      ['اللهم إني أسألك الجنة وأعوذ بك من النار.', 3],
      ['اللهم أجرني من النار.', 7],
      ['اللهم صل وسلم وبارك على نبينا محمد.', 10],
      ['سبحان الله وبحمده، سبحان الله العظيم.', 1],
      ['أستغفر الله وأتوب إليه.', 3],
      ['اللهم تقبل مني إنك أنت السميع العليم.', 1],
      ['رب أعني ولا تعن علي، وانصرني ولا تنصر علي.', 1],
      ['اللهم اغفر للمؤمنين والمؤمنات.', 1],
    ],
  },

];

class HomePage extends StatefulWidget {
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const HomePage({
    super.key,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final List<Zikr> favorites = [];

  void openSection(Map<String, dynamic> section) {
    final items = (section['items'] as List)
        .map((e) => Zikr(e[0] as String, target: e[1] as int))
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ZikrPage(
          title: section['title'] as String,
          items: items,
          onFavorite: (z) {
            setState(() {
              if (z.favorite) {
                if (!favorites.contains(z)) favorites.add(z);
              } else {
                favorites.remove(z);
              }
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('أذكاري'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'الإعدادات',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsPage(
                  darkMode: widget.darkMode,
                  onDarkModeChanged: widget.onDarkModeChanged,
                ),
              ),
            ),
            icon: const Icon(Icons.settings_rounded),
          ),
        ],
      ),
      body: tab == 0
          ? _buildHome()
          : tab == 1
          ? _buildTasbeeh()
          : _buildFavorites(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.fingerprint),
            label: 'السبحة',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'المفضلة',
          ),
        ],
      ),
    );
  }

  Widget _buildHome() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.94, end: 1),
          duration: const Duration(milliseconds: 550),
          curve: Curves.easeOutBack,
          builder: (context, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Theme.of(context).colorScheme.primaryContainer,
                  Theme.of(context).colorScheme.surfaceContainerHighest,
                ],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.12),
                ),
              ],
            ),
            child: const Column(
              children: [
                Icon(Icons.auto_awesome_rounded, size: 52),
                SizedBox(height: 10),
                Text(
                  'اذكر الله واطمئن',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  'أذكار وأدعية في مكان واحد',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...sections.asMap().entries.map(
              (entry) {
            final index = entry.key;
            final section = entry.value;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(milliseconds: 350 + (index * 80)),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) => Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 14 * (1 - value)),
                    child: child,
                  ),
                ),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => openSection(section),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor:
                            Theme.of(context).colorScheme.primaryContainer,
                            child: Icon(section['icon'] as IconData),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              section['title'] as String,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const Icon(Icons.arrow_back_ios_new, size: 17),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTasbeeh() => const TasbeehPage();

  Widget _buildFavorites() {
    if (favorites.isEmpty) {
      return const Center(
        child: Text('لا توجد أذكار في المفضلة بعد.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: favorites.length,
      itemBuilder: (_, i) => Card(
        child: ListTile(
          title: Text(
            favorites[i].text,
            textAlign: TextAlign.right,
          ),
          trailing: IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              setState(() {
                favorites[i].favorite = false;
                favorites.removeAt(i);
              });
            },
          ),
        ),
      ),
    );
  }
}

class ZikrPage extends StatefulWidget {
  final String title;
  final List<Zikr> items;
  final void Function(Zikr) onFavorite;

  const ZikrPage({
    super.key,
    required this.title,
    required this.items,
    required this.onFavorite,
  });

  @override
  State<ZikrPage> createState() => _ZikrPageState();
}

class _ZikrPageState extends State<ZikrPage> {
  String query = '';
  bool completionShown = false;

  @override
  Widget build(BuildContext context) {
    final filtered = widget.items
        .where((z) => z.text.contains(query.trim()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              textDirection: TextDirection.rtl,
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: 'ابحث في الأذكار',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final z = filtered[i];
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOut,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: z.count >= z.target
                          ? Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.45)
                          : Colors.transparent,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: z.count >= z.target ? 14 : 7,
                        offset: const Offset(0, 4),
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(z.count >= z.target ? 0.10 : 0.04),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() => z.favorite = !z.favorite);
                                widget.onFavorite(z);
                              },
                              icon: Icon(
                                z.favorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                '${i + 1}',
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          z.text,
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                            height: 1.8,
                          ),
                        ),
                        const SizedBox(height: 14),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          transitionBuilder: (child, animation) =>
                              ScaleTransition(scale: animation, child: child),
                          child: Text(
                            z.count >= z.target
                                ? 'اكتمل الذكر ✓'
                                : 'متبقي: ${z.target - z.count} مرة',
                            key: ValueKey('${z.count}-${z.target}'),
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: z.count >= z.target
                                  ? Colors.green
                                  : Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: 0.97,
                            end: z.count >= z.target ? 1.0 : 1.0,
                          ),
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOutBack,
                          builder: (context, scale, child) =>
                              Transform.scale(scale: scale, child: child),
                          child: FilledButton.icon(
                            icon: const Icon(Icons.touch_app_rounded),
                            label: Text(
                              z.count >= z.target
                                  ? 'اكتمل ✓'
                                  : 'اضغط للتكرار (${z.count + 1}/${z.target})',
                            ),
                            onPressed: z.count >= z.target
                                ? null
                                : () {
                              setState(() {
                                z.count++;
                              });

                              final allCompleted = widget.items.every(
                                    (item) => item.count >= item.target,
                              );

                              if (allCompleted && !completionShown) {
                                completionShown = true;

                                Future.delayed(
                                  const Duration(milliseconds: 250),
                                      () {
                                    if (!mounted) return;

                                    showDialog<void>(
                                      context: context,
                                      builder: (dialogContext) =>
                                          AlertDialog(
                                            title: const Text(
                                              'بارك الله فيك',
                                              textDirection:
                                              TextDirection.rtl,
                                            ),
                                            content: Text(
                                              'أحسنت! أكملت ${widget.title} كلها.',
                                              textDirection:
                                              TextDirection.rtl,
                                              textAlign: TextAlign.center,
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.of(
                                                      dialogContext,
                                                    ).pop(),
                                                child: const Text('حسنًا'),
                                              ),
                                            ],
                                          ),
                                    );
                                  },
                                );
                              }
                            },
                          ),
                        ),
                        if (z.count >= z.target)
                          TextButton(
                            onPressed: () {
                              setState(() {
                                z.count = 0;
                                completionShown = false;
                              });
                            },
                            child: const Text('إعادة العداد'),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {
  int count = 0;
  int target = 33;
  String phrase = 'سبحان الله';

  void increment() {
    setState(() {
      if (count < target) count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = target == 0 ? 0.0 : count / target;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                children: [
                  const Text(
                    'السبحة الإلكترونية',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    initialValue: phrase,
                    decoration: const InputDecoration(
                      labelText: 'الذكر',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      'سبحان الله',
                      'الحمد لله',
                      'الله أكبر',
                      'لا إله إلا الله',
                      'أستغفر الله',
                    ]
                        .map(
                          (x) => DropdownMenuItem(
                        value: x,
                        child: Text(x),
                      ),
                    )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) {
                        setState(() => phrase = v);
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  Text(
                    phrase,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: progress),
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    builder: (context, animatedProgress, _) => SizedBox(
                      width: 88,
                      height: 88,
                      child: CircularProgressIndicator(
                        value: animatedProgress,
                        strokeWidth: 8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Text(
                      '$count / $target',
                      key: ValueKey('$count/$target'),
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: 170,
                    height: 170,
                    child: FilledButton(
                      onPressed: count >= target ? null : increment,
                      style: FilledButton.styleFrom(
                        shape: const CircleBorder(),
                      ),
                      child: const Icon(
                        Icons.touch_app,
                        size: 56,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      OutlinedButton(
                        onPressed: () => setState(() => count = 0),
                        child: const Text('تصفير'),
                      ),
                      DropdownButton<int>(
                        value: target,
                        items: const [10, 33, 99, 100]
                            .map(
                              (x) => DropdownMenuItem(
                            value: x,
                            child: Text('الهدف $x'),
                          ),
                        )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setState(() {
                              target = v;
                              if (count > target) count = target;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const SettingsPage({
    super.key,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('الوضع الليلي'),
            secondary: const Icon(Icons.dark_mode),
            value: widget.darkMode,
            onChanged: widget.onDarkModeChanged,
          ),
          SwitchListTile(
            title: const Text('التذكيرات'),
            secondary: const Icon(Icons.notifications),
            value: notifications,
            onChanged: (v) => setState(() => notifications = v),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('عن التطبيق'),
            subtitle: Text('أذكاري - نسخة تجريبية'),
          ),
        ],
      ),
    );
  }
}
