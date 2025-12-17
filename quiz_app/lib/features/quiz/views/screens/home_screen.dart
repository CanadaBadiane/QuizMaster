import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:quiz_app/core/theme/theme_provider.dart';
import 'package:quiz_app/core/widgets/snow_button.dart';

import '../../models/category.dart';
import '../../viewmodels/quiz_view_model.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QuizViewModel>();
    final themeProvider = context.watch<ThemeProvider>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isMarathon = vm.mode == GameMode.marathon;
    final isDaily = vm.mode == GameMode.defiQuotidien;

    final categoryOk = isMarathon || vm.selectedCategory != null;
    final dailyOk = !isDaily || vm.canStartDailyToday;
    final canStart = categoryOk && dailyOk;

    void toggleTheme() {
      final currentlyDark =
          themeProvider.themeMode == ThemeMode.dark ||
          (themeProvider.themeMode == ThemeMode.system && isDark);
      themeProvider.setThemeMode(
        currentlyDark ? ThemeMode.light : ThemeMode.dark,
      );
    }

    void startQuiz() {
      vm.resetQuiz();
      vm.startQuiz();
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const QuizScreen()));
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: _Tokens.backgroundGradient(isDark)),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;

              final maxContentW = w >= 1200
                  ? 1080.0
                  : (w >= 900 ? 900.0 : (w >= 600 ? 640.0 : w));

              final twoCols = w >= 900;

              final reason = _startReason(
                isMarathon: isMarathon,
                selected: vm.selectedCategory,
                isDaily: isDaily,
                canStartDaily: dailyOk,
              );

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxContentW),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      _Tokens.pagePad,
                      _Tokens.pagePadTop,
                      _Tokens.pagePad,
                      _Tokens.pagePad,
                    ),
                    child: Column(
                      children: [
                        _TopBar(isDark: isDark, onToggleTheme: toggleTheme),
                        const SizedBox(height: 14),

                        _HeroHeader(
                          isDark: isDark,
                          bestScore: vm.bestScore,
                          dailyLocked: isDaily && !vm.canStartDailyToday,
                        ),
                        const SizedBox(height: 16),

                        Expanded(
                          child: twoCols
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          _GlassCard(
                                            isDark: isDark,
                                            title: 'Catégorie',
                                            subtitle: isMarathon
                                                ? 'Marathon = toutes catégories'
                                                : 'Choisis une catégorie pour commencer',
                                            child: _CategoryPicker(
                                              isDark: isDark,
                                              enabled: !isMarathon,
                                              categories: vm.categories,
                                              selected: vm.selectedCategory,
                                              onChanged: vm.selectCategory,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          _GlassCard(
                                            isDark: isDark,
                                            title: 'Stats',
                                            subtitle:
                                                'Ton meilleur score global',
                                            child: _StatsRow(
                                              isDark: isDark,
                                              bestScore: vm.bestScore,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          _GlassCard(
                                            isDark: isDark,
                                            title: 'Mode de jeu',
                                            subtitle:
                                                'Choisis ton défi (cartes)',
                                            child: _ModeGrid(
                                              isDark: isDark,
                                              value: vm.mode,
                                              onChanged: vm.setMode,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          _StartCTA(
                                            isDark: isDark,
                                            canStart: canStart,
                                            reason: reason,
                                            onStart: startQuiz,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              : ListView(
                                  children: [
                                    _GlassCard(
                                      isDark: isDark,
                                      title: 'Catégorie',
                                      subtitle: isMarathon
                                          ? 'Marathon = toutes catégories'
                                          : 'Choisis une catégorie pour commencer',
                                      child: _CategoryPicker(
                                        isDark: isDark,
                                        enabled: !isMarathon,
                                        categories: vm.categories,
                                        selected: vm.selectedCategory,
                                        onChanged: vm.selectCategory,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _GlassCard(
                                      isDark: isDark,
                                      title: 'Mode de jeu',
                                      subtitle: 'Choisis ton défi (cartes)',
                                      child: _ModeGrid(
                                        isDark: isDark,
                                        value: vm.mode,
                                        onChanged: vm.setMode,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _GlassCard(
                                      isDark: isDark,
                                      title: 'Stats',
                                      subtitle: 'Ton meilleur score global',
                                      child: _StatsRow(
                                        isDark: isDark,
                                        bestScore: vm.bestScore,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _StartCTA(
                                      isDark: isDark,
                                      canStart: canStart,
                                      reason: reason,
                                      onStart: startQuiz,
                                    ),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  static String? _startReason({
    required bool isMarathon,
    required Category? selected,
    required bool isDaily,
    required bool canStartDaily,
  }) {
    if (!isMarathon && selected == null) return 'Sélectionne une catégorie.';
    if (isDaily && !canStartDaily) {
      return 'Défi quotidien déjà joué aujourd’hui. Reviens demain ';
    }
    return null;
  }
}

class _Tokens {
  // Layout
  static const double pagePad = 18;
  static const double pagePadTop = 14;
  static const double radiusCard = 20;
  static const double radiusInner = 16;
  static const double radiusPill = 999;

  // Shadows (light mode only)
  static const BoxShadow softShadow = BoxShadow(
    color: Color(0x20000000),
    blurRadius: 18,
    offset: Offset(0, 10),
  );

  static const BoxShadow heroShadow = BoxShadow(
    color: Color(0x1F000000),
    blurRadius: 16,
    offset: Offset(0, 8),
  );

  // Color accents
  static const Color brandBlue = Color(0xFF3B83E2);
  // Gradients Light and dark
  static LinearGradient backgroundGradient(bool isDark) {
    return LinearGradient(
      colors: isDark
          ? const [
              Color.fromARGB(255, 52, 107, 173),
              Color.fromARGB(255, 30, 69, 107),
              Color.fromARGB(255, 11, 49, 85),
            ]
          : const [Color(0xFFF4FAFF), Color(0xFFE8F3FF), Color(0xFFDCEEFF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  static LinearGradient heroGradient(bool isDark) {
    return LinearGradient(
      colors: isDark
          ? const [Color(0xFF0B2342), Color(0xFF123A6B)]
          : const [Color(0xFFFFFFFF), Color(0xFFF4F8FF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  static Color cardBg(bool isDark) =>
      isDark ? const Color(0xFF0B1B2D) : Colors.white.withOpacity(0.96);

  static Color innerBg(bool isDark) =>
      isDark ? const Color(0xFF0F2942) : const Color(0xFFF6F7FB);

  static Color title(bool isDark) =>
      isDark ? Colors.white : const Color(0xFF0B1220);

  static Color sub(bool isDark) => isDark ? Colors.white70 : Colors.black87;

  static Color border(bool isDark) => isDark ? Colors.white12 : Colors.black12;
}

class _TopBar extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const _TopBar({required this.isDark, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final titleColor = _Tokens.title(isDark);

    return Row(
      children: [
        // Logo cercle + ombre (asset)
        const _LogoCircle(assetPath: 'assets/images/logo.png', size: 44),
        const SizedBox(width: 12),
        Text(
          'Quiz Master',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: titleColor,
            letterSpacing: 0.2,
          ),
        ),
        const Spacer(),
        IconButton(
          tooltip: isDark ? 'Mode clair' : 'Mode sombre',
          onPressed: onToggleTheme,
          icon: Icon(
            isDark ? Icons.wb_sunny_rounded : Icons.dark_mode_rounded,
            color: titleColor,
          ),
        ),
        // Ajout du bouton neige
        const SnowButton(),
      ],
    );
  }
}

class _LogoCircle extends StatelessWidget {
  final String assetPath;
  final double size;

  const _LogoCircle({required this.assetPath, this.size = 44});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDark
            ? Colors.white.withOpacity(0.08)
            : Colors.white.withOpacity(0.95),
        border: Border.all(color: _Tokens.border(isDark)),
        boxShadow: [
          if (!isDark)
            const BoxShadow(
              color: Color(0x22000000),
              blurRadius: 14,
              offset: Offset(0, 8),
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Image.asset(
          assetPath,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Icon(
            Icons.psychology_alt_rounded,
            color: isDark ? Colors.white : _Tokens.brandBlue,
          ),
        ),
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  final bool isDark;
  final int bestScore;
  final bool dailyLocked;

  const _HeroHeader({
    required this.isDark,
    required this.bestScore,
    required this.dailyLocked,
  });

  @override
  Widget build(BuildContext context) {
    final title = _Tokens.title(isDark);
    final sub = _Tokens.sub(isDark);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: _Tokens.heroGradient(isDark),
        borderRadius: BorderRadius.circular(_Tokens.radiusCard),
        border: Border.all(color: _Tokens.border(isDark)),
        boxShadow: [if (!isDark) _Tokens.heroShadow],
      ),
      child: Row(
        children: [
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_Tokens.radiusInner),
              color: isDark ? Colors.white10 : const Color(0xFFEEF6FF),
              border: Border.all(color: _Tokens.border(isDark)),
            ),
            child: Icon(
              dailyLocked ? Icons.lock_rounded : Icons.rocket_launch_rounded,
              color: isDark ? Colors.white : _Tokens.brandBlue,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dailyLocked ? 'Défi quotidien verrouillé' : 'Prêt à jouer ?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: title,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dailyLocked
                      ? 'Reviens demain pour un nouveau défi.'
                      : 'Choisis une catégorie, un mode, puis lance le quiz.',
                  style: TextStyle(color: sub),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          _Pill(
            isDark: isDark,
            icon: Icons.emoji_events_rounded,
            text: 'Best: $bestScore',
          ),
        ],
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  final bool isDark;
  final String title;
  final String subtitle;
  final Widget child;

  const _GlassCard({
    required this.isDark,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final titleColor = _Tokens.title(isDark);
    final subColor = _Tokens.sub(isDark);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _Tokens.cardBg(isDark),
        borderRadius: BorderRadius.circular(_Tokens.radiusCard),
        border: Border.all(color: _Tokens.border(isDark)),
        boxShadow: [if (!isDark) _Tokens.softShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: subColor)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _CategoryPicker extends StatelessWidget {
  final bool isDark;
  final bool enabled;
  final List<Category> categories;
  final Category? selected;
  final ValueChanged<Category?> onChanged;

  const _CategoryPicker({
    required this.isDark,
    required this.enabled,
    required this.categories,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: _Tokens.innerBg(isDark),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _Tokens.border(isDark)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Category>(
          value: enabled ? selected : null,
          isExpanded: true,
          hint: Text(
            enabled
                ? 'Sélectionner une catégorie'
                : 'Toutes catégories (marathon)',
          ),
          items: categories
              .map(
                (c) =>
                    DropdownMenuItem<Category>(value: c, child: Text(c.name)),
              )
              .toList(),
          onChanged: enabled ? onChanged : null,
        ),
      ),
    );
  }
}

class _ModeGrid extends StatelessWidget {
  final bool isDark;
  final GameMode value;
  final ValueChanged<GameMode> onChanged;

  const _ModeGrid({
    required this.isDark,
    required this.value,
    required this.onChanged,
  });
  // Mode de jeu (cartes)
  @override
  Widget build(BuildContext context) {
    final items = <_ModeItem>[
      const _ModeItem(
        mode: GameMode.normal,
        title: 'Normal',
        desc: '20 questions • 15s',
        icon: Icons.grid_view_rounded,
      ),
      const _ModeItem(
        mode: GameMode.rapide,
        title: 'Rapide',
        desc: '10 questions • 15s',
        icon: Icons.bolt_rounded,
      ),
      const _ModeItem(
        mode: GameMode.marathon,
        title: 'Marathon',
        desc: '50 questions • 5s',
        icon: Icons.timer_rounded,
      ),
      const _ModeItem(
        mode: GameMode.survie,
        title: 'Survie',
        desc: 'Stop à la 1ère erreur',
        icon: Icons.shield_rounded,
      ),
      const _ModeItem(
        mode: GameMode.defiQuotidien,
        title: 'Daily',
        desc: '1 fois / jour',
        icon: Icons.calendar_month_rounded,
      ),
    ];

    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 520 ? 2 : 1;
        const spacing = 12.0;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: items.map((it) {
            final isSelected = it.mode == value;
            final cardW = cols == 2 ? (c.maxWidth - spacing) / 2 : c.maxWidth;

            return SizedBox(
              width: cardW,
              child: _ModeCard(
                isDark: isDark,
                selected: isSelected,
                item: it,
                onTap: () => onChanged(it.mode),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _ModeItem {
  final GameMode mode;
  final String title;
  final String desc;
  final IconData icon;

  const _ModeItem({
    required this.mode,
    required this.title,
    required this.desc,
    required this.icon,
  });
}

class _ModeCard extends StatelessWidget {
  final bool isDark;
  final bool selected;
  final _ModeItem item;
  final VoidCallback onTap;

  const _ModeCard({
    required this.isDark,
    required this.selected,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final base = isDark ? const Color(0xFF0E243A) : const Color(0xFFF6F8FF);
    final selectedBg = isDark
        ? const Color(0xFF143A5D)
        : const Color(0xFFEAF2FF);

    final title = _Tokens.title(isDark);
    final sub = _Tokens.sub(isDark);

    final border = selected ? _Tokens.brandBlue : _Tokens.border(isDark);

    final iconColor = selected
        ? _Tokens.brandBlue
        : (isDark ? Colors.white : _Tokens.brandBlue);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? selectedBg : base,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: border, width: selected ? 1.6 : 1.0),
          ),
          child: Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: isDark ? Colors.white10 : Colors.white,
                  border: Border.all(color: _Tokens.border(isDark)),
                ),
                child: Icon(item.icon, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: title,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(item.desc, style: TextStyle(color: sub)),
                  ],
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_circle_rounded,
                  color: isDark
                      ? const Color.fromARGB(255, 59, 131, 226)
                      : _Tokens.brandBlue,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final bool isDark;
  final int bestScore;

  const _StatsRow({required this.isDark, required this.bestScore});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            isDark: isDark,
            icon: Icons.emoji_events_rounded,
            label: 'Meilleur score',
            value: '$bestScore',
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final String label;
  final String value;

  const _StatTile({
    required this.isDark,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final title = _Tokens.title(isDark);
    final sub = _Tokens.sub(isDark);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _Tokens.innerBg(isDark),
        borderRadius: BorderRadius.circular(_Tokens.radiusInner),
        border: Border.all(color: _Tokens.border(isDark)),
      ),
      child: Row(
        children: [
          Icon(icon, color: isDark ? Colors.white : _Tokens.brandBlue),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: sub)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: title,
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

class _StartCTA extends StatelessWidget {
  final bool isDark;
  final bool canStart;
  final String? reason;
  final VoidCallback onStart;

  const _StartCTA({
    required this.isDark,
    required this.canStart,
    required this.reason,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final infoColor = _Tokens.sub(isDark);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _Tokens.cardBg(isDark),
        borderRadius: BorderRadius.circular(_Tokens.radiusCard),
        border: Border.all(color: _Tokens.border(isDark)),
        boxShadow: [if (!isDark) _Tokens.softShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (reason != null) ...[
            Row(
              children: [
                Icon(Icons.info_outline_rounded, size: 18, color: infoColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(reason!, style: TextStyle(color: infoColor)),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          SizedBox(
            height: 54,
            child: ElevatedButton(
              onPressed: canStart ? onStart : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark
                    // ? _Tokens.brandBlue
                    ? const Color.fromARGB(255, 3, 41, 77)
                    : _Tokens.brandBlue,
                foregroundColor: Colors.white,
                disabledBackgroundColor: isDark
                    ? Colors.white10
                    : Colors.black12,
                disabledForegroundColor: isDark
                    ? Colors.white38
                    : Colors.black38,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow_rounded),
                  SizedBox(width: 8),
                  Text(
                    'Commencer le quiz',
                    style: TextStyle(fontWeight: FontWeight.w900),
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

class _Pill extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final String text;

  const _Pill({required this.isDark, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _Tokens.innerBg(isDark),
        borderRadius: BorderRadius.circular(_Tokens.radiusPill),
        border: Border.all(color: _Tokens.border(isDark)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: isDark ? Colors.white : _Tokens.brandBlue,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              color: _Tokens.title(isDark),
            ),
          ),
        ],
      ),
    );
  }
}
