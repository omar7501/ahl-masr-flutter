import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const AhlMasrApp());

// ─────────────────────────────────────────────────────────────
// Localization
// ─────────────────────────────────────────────────────────────
class L10n {
  final bool ar;
  const L10n(this.ar);

  String t(String key) {
    final map = ar ? _ar : _en;
    return map[key] ?? key;
  }

  static const _en = <String, String>{
    'title': 'Ahl Masr Restaurant',
    'tagline': 'Cook • Serve • Upgrade',
    'play': 'Start round',
    'shop': 'Upgrades',
    'level': 'Level',
    'coins': 'Coins',
    'lives': 'Lives',
    'order': 'Order',
    'serve': 'Serve',
    'time': 'Time',
    'ingredients': 'Ingredients',
    'correct': 'Perfect!',
    'wrong': 'Wrong ingredient',
    'roundDone': 'Round complete',
    'next': 'Next round',
    'home': 'Home',
    'buy': 'Upgrade',
    'max': 'Max',
    'grill': 'Faster grill',
    'grillDesc': '+2s to every order timer',
    'life': 'Extra heart',
    'lifeDesc': '+1 life per round',
    'worth': 'Bigger tips',
    'worthDesc': '+20% coins per order',
    'lang': 'العربية',
    'start': 'Tap the ingredients in the order shown',
  };

  static const _ar = <String, String>{
    'title': 'مطعم أهل مصر',
    'tagline': 'اطبخ • قدّم • طوّر',
    'play': 'ابدأ الجولة',
    'shop': 'الترقيات',
    'level': 'المستوى',
    'coins': 'العملات',
    'lives': 'القلوب',
    'order': 'الطلب',
    'serve': 'قدّم',
    'time': 'الوقت',
    'ingredients': 'المكونات',
    'correct': 'تمام!',
    'wrong': 'مكوّن غلط',
    'roundDone': 'خلصت الجولة',
    'next': 'الجولة التالية',
    'home': 'الرئيسية',
    'buy': 'ترقية',
    'max': 'الحد الأقصى',
    'grill': 'شواية أسرع',
    'grillDesc': '+2 ثانية لكل طلب',
    'life': 'قلب إضافي',
    'lifeDesc': '+1 قلب في الجولة',
    'worth': 'بقشيش أكبر',
    'worthDesc': '+20% عملات لكل طلب',
    'lang': 'English',
    'start': 'اضغط المكونات بترتيب الطلب',
  };
}

// ─────────────────────────────────────────────────────────────
// Models
// ─────────────────────────────────────────────────────────────
class Recipe {
  final String nameEn;
  final String nameAr;
  final List<String> steps;
  final int coins;
  final int seconds;
  const Recipe(this.nameEn, this.nameAr, this.steps, this.coins, this.seconds);
  String name(bool ar) => ar ? nameAr : nameEn;
}

const kIngredients = <String, String>{
  'bread': '🥖',
  'meat': '🥩',
  'onion': '🧅',
  'tomato': '🍅',
  'cheese': '🧀',
  'salad': '🥗',
  'rice': '🍚',
  'fish': '🐟',
  'lemon': '🍋',
  'tea': '🍵',
};

const kRecipes = <Recipe>[
  Recipe('Koshari', 'كشري', ['rice', 'onion', 'tomato'], 30, 18),
  Recipe('Hawawshi', 'حواوشي', ['bread', 'meat', 'onion'], 40, 20),
  Recipe('Grilled Fish', 'سمك مشوي', ['fish', 'lemon', 'salad'], 55, 22),
  Recipe('Feteer', 'فطيرة', ['bread', 'cheese', 'meat'], 45, 19),
  Recipe('Mint Tea', 'شاي بالنعناع', ['tea', 'lemon'], 20, 14),
];

class GameState extends ChangeNotifier {
  int coins = 120;
  int level = 1;
  int grillLevel = 0;
  int lifeLevel = 0;
  int worthLevel = 0;

  int lives = 3;
  int score = 0;
  int servedInRound = 0;
  int targetOrders = 4;
  bool roundOver = false;

  Recipe? order;
  List<String> progress = [];
  int secondsLeft = 0;
  Timer? _ticker;

  final Random _rnd = Random();

  int get maxLives => 3 + lifeLevel;
  double get tipFactor => 1 + 0.2 * worthLevel;
  int get orderSecondsBonus => 2 * grillLevel;

  int priceOf(String key) {
    switch (key) {
      case 'grill':
        return 80 + grillLevel * 40;
      case 'life':
        return 120 + lifeLevel * 60;
      case 'worth':
        return 100 + worthLevel * 50;
      default:
        return 999;
    }
  }

  bool atMax(String key) {
    switch (key) {
      case 'grill':
        return grillLevel >= 3;
      case 'life':
        return lifeLevel >= 2;
      case 'worth':
        return worthLevel >= 3;
      default:
        return true;
    }
  }

  bool buy(String key) {
    if (atMax(key)) return false;
    final p = priceOf(key);
    if (coins < p) return false;
    coins -= p;
    if (key == 'grill') grillLevel++;
    if (key == 'life') lifeLevel++;
    if (key == 'worth') worthLevel++;
    notifyListeners();
    return true;
  }

  void startRound() {
    lives = maxLives;
    servedInRound = 0;
    roundOver = false;
    targetOrders = 4 + level;
    _nextOrder();
    notifyListeners();
  }

  void _nextOrder() {
    if (servedInRound >= targetOrders) {
      _endRound();
      return;
    }
    final idx = _rnd.nextInt(kRecipes.length);
    order = kRecipes[idx];
    progress = [];
    secondsLeft = order!.seconds + orderSecondsBonus;
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (t) {
      secondsLeft--;
      if (secondsLeft <= 0) {
        t.cancel();
        _failOrder();
      } else {
        notifyListeners();
      }
    });
  }

  void _failOrder() {
    lives--;
    if (lives <= 0) {
      _endRound();
    } else {
      progress = [];
      _nextOrder();
    }
    notifyListeners();
  }

  void _endRound() {
    _ticker?.cancel();
    roundOver = true;
    if (servedInRound >= targetOrders) {
      level++;
      coins += 25 * level;
    }
    notifyListeners();
  }

  /// returns 'correct' | 'complete' | 'wrong'
  String tap(String ingredient) {
    final o = order;
    if (o == null || roundOver) return 'wrong';
    final expected = o.steps[progress.length];
    if (ingredient != expected) {
      lives--;
      progress = [];
      if (lives <= 0) {
        _endRound();
      } else {
        notifyListeners();
      }
      return 'wrong';
    }
    progress.add(ingredient);
    if (progress.length == o.steps.length) {
      final gain = (o.coins * tipFactor).round();
      coins += gain;
      score += gain;
      servedInRound++;
      _nextOrder();
      return 'complete';
    }
    notifyListeners();
    return 'correct';
  }

  void disposeGame() => _ticker?.cancel();

  void resetAll() {
    _ticker?.cancel();
    coins = 120;
    level = 1;
    grillLevel = 0;
    lifeLevel = 0;
    worthLevel = 0;
    startRound();
  }
}

// ─────────────────────────────────────────────────────────────
// App
// ─────────────────────────────────────────────────────────────
class AhlMasrApp extends StatefulWidget {
  const AhlMasrApp({super.key});
  @override
  State<AhlMasrApp> createState() => _AhlMasrAppState();
}

class _AhlMasrAppState extends State<AhlMasrApp> {
  bool ar = false;
  final GameState game = GameState();

  @override
  void dispose() {
    game.disposeGame();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n(ar);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ahl Masr Restaurant',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B2A2F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFC94A),
          secondary: Color(0xFF31B39A),
          surface: Color(0xFF10383C),
        ),
        fontFamily: 'Roboto',
      ),
      home: AnimatedBuilder(
        animation: game,
        builder: (context, _) => Directionality(
          textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
          child: HomeScreen(
            game: game,
            l10n: l,
            onToggleLang: () => setState(() => ar = !ar),
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final GameState game;
  final L10n l10n;
  final VoidCallback onToggleLang;
  const HomeScreen({super.key, required this.game, required this.l10n, required this.onToggleLang});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF08232A), Color(0xFF0E4A46), Color(0xFF07202B)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: onToggleLang,
                        child: Text(l10n.t('lang')),
                      ),
                    ),
                    const Spacer(),
                    const Text('🍳', style: TextStyle(fontSize: 92)),
                    const SizedBox(height: 12),
                    Text(
                      l10n.t('title'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFFFE6A8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.t('tagline'),
                      style: const TextStyle(fontSize: 18, color: Colors.white70),
                    ),
                    const SizedBox(height: 28),
                    _Stats(game: game, l10n: l10n),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          backgroundColor: const Color(0xFFFFC94A),
                          foregroundColor: const Color(0xFF08232A),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () {
                          game.startRound();
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => GameScreen(game: game, l10n: l10n),
                          ));
                        },
                        child: Text(l10n.t('play'),
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        minimumSize: const Size(double.infinity, 0),
                        side: const BorderSide(color: Colors.white24),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => ShopScreen(game: game, l10n: l10n)),
                      ),
                      child: Text(l10n.t('shop'), style: const TextStyle(fontSize: 18)),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  final GameState game;
  final L10n l10n;
  const _Stats({required this.game, required this.l10n});

  @override
  Widget build(BuildContext context) {
    Widget chip(String label, String value, IconData icon) => Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Column(
              children: [
                Icon(icon, color: const Color(0xFFFFC94A), size: 22),
                const SizedBox(height: 6),
                Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.white60)),
              ],
            ),
          ),
        );

    return Row(
      children: [
        chip(l10n.t('coins'), '${game.coins}', Icons.monetization_on_outlined),
        chip(l10n.t('level'), '${game.level}', Icons.flag_outlined),
        chip(l10n.t('lives'), '${game.maxLives}', Icons.favorite_border),
      ],
    );
  }
}

class GameScreen extends StatefulWidget {
  final GameState game;
  final L10n l10n;
  const GameScreen({super.key, required this.game, required this.l10n});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  String? toast;

  void _showToast(String msg) {
    setState(() => toast = msg);
    Timer(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => toast = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.game;
    final l = widget.l10n;
    final order = g.order;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A2A33), Color(0xFF0E4247)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        const Spacer(),
                        _pill('🪙 ${g.coins}'),
                        const SizedBox(width: 8),
                        _pill('❤️ ${g.lives}'),
                        const SizedBox(width: 8),
                        _pill('⏱ ${g.secondsLeft}s'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (order != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.07),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFFFC94A).withValues(alpha: 0.35)),
                        ),
                        child: Column(
                          children: [
                            Text('${l.t('order')} • ${order.name(l.ar)}',
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: order.steps.map((s) {
                                final done = g.progress.length > order.steps.indexOf(s) &&
                                    g.progress.contains(s);
                                return Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  width: 58,
                                  height: 58,
                                  decoration: BoxDecoration(
                                    color: done
                                        ? const Color(0xFF31B39A).withValues(alpha: 0.35)
                                        : Colors.white.withValues(alpha: 0.06),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: Colors.white24),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(kIngredients[s] ?? '?',
                                      style: const TextStyle(fontSize: 26)),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 10),
                            Text(l.t('start'),
                                style: const TextStyle(fontSize: 13, color: Colors.white60)),
                          ],
                        ),
                      ),
                    const SizedBox(height: 18),
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: 4,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        children: kIngredients.entries.map((e) {
                          return InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: g.roundOver
                                ? null
                                : () {
                                    final r = g.tap(e.key);
                                    if (r == 'wrong') _showToast(l.t('wrong'));
                                    if (r == 'complete') _showToast(l.t('correct'));
                                  },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white12),
                              ),
                              alignment: Alignment.center,
                              child: Text(e.value, style: const TextStyle(fontSize: 30)),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    if (toast != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(toast!,
                            style: const TextStyle(fontSize: 16, color: Color(0xFFFFC94A))),
                      ),
                    if (g.roundOver)
                      Column(
                        children: [
                          Text(l.t('roundDone'),
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: Text(l.t('home')),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FilledButton(
                                  onPressed: () {
                                    g.startRound();
                                    setState(() {});
                                  },
                                  child: Text(l.t('next')),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _pill(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white12),
        ),
        child: Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      );
}

class ShopScreen extends StatelessWidget {
  final GameState game;
  final L10n l10n;
  const ShopScreen({super.key, required this.game, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('grill', '🔥', l10n.t('grill'), l10n.t('grillDesc')),
      ('life', '❤️', l10n.t('life'), l10n.t('lifeDesc')),
      ('worth', '💰', l10n.t('worth'), l10n.t('worthDesc')),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.t('shop')),
        backgroundColor: Colors.transparent,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: Text('🪙 ${game.coins}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final (key, emoji, title, desc) = items[i];
          final maxed = game.atMax(key);
          final price = game.priceOf(key);
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 34)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(desc, style: const TextStyle(fontSize: 13, color: Colors.white60)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                FilledButton(
                  onPressed: maxed || game.coins < price
                      ? null
                      : () {
                          game.buy(key);
                          (context as Element).markNeedsBuild();
                        },
                  child: Text(maxed ? l10n.t('max') : '\$$price'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
