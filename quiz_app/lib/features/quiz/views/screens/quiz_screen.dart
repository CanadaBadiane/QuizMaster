import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/question.dart';
import '../../viewmodels/quiz_view_model.dart';
import 'result_screen.dart';
import 'package:quiz_app/core/widgets/snow_button.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final TextEditingController _shortAnswerController = TextEditingController();
  bool _navigatedToResult = false;

  @override
  void dispose() {
    _shortAnswerController.dispose();
    super.dispose();
  }

  // ----------------------------------
  // Navigation vers l’écran de résultat une seule fois
  void _goToResultOnce() {
    if (_navigatedToResult) return;
    _navigatedToResult = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const ResultScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QuizViewModel>();
    final q = vm.currentQuestion;
    // Si le quiz est terminé (fin normale ou survie) → écran de résultat
    if (vm.isFinished) _goToResultOnce();

    if (q == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final total = vm.questions.isEmpty ? 1 : vm.questions.length;
    final current = vm.currentIndex + 1;
    final progress = (current / total).clamp(0.0, 1.0);

    // COLORS (PRO + CONSISTENT)
    final bgGradient = LinearGradient(
      colors: isDark
          ? const [Color(0xFF07150F), Color(0xFF0F3D23)]
          : const [Color(0xFFE9F7EF), Color(0xFF8FD3A8)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    final questionCardBg = isDark ? const Color(0xFF0F1B15) : Colors.white;
    final questionTextColor = isDark ? Colors.white : const Color(0xFF111827);
    final subtleTextColor = isDark ? Colors.white70 : Colors.black87;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('Quiz'),
        backgroundColor: isDark
            ? const Color(0xFF0F3D23)
            : Colors.green.shade700,
        foregroundColor: Colors.white,
        actions: [
          // Ajout du bouton neige
          const SnowButton(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Center(
              child: Text(
                'Score: ${vm.score}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(gradient: bgGradient),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxW = constraints.maxWidth;
              final contentWidth = maxW >= 980
                  ? 900.0
                  : (maxW >= 720 ? 680.0 : maxW);

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: contentWidth),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // TOP: progress + timer
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Question $current / $total',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 14,
                                      color: subtleTextColor,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: progress,
                                      minHeight: 10,
                                      backgroundColor: isDark
                                          ? Colors.white12
                                          : Colors.black12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            _TimerPill(seconds: vm.remainingSeconds),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // QUESTION CARD
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: questionCardBg,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isDark ? Colors.white12 : Colors.black12,
                            ),
                            boxShadow: [
                              if (!isDark)
                                const BoxShadow(
                                  color: Color(0x22000000),
                                  blurRadius: 18,
                                  offset: Offset(0, 10),
                                ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                q.question,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: questionTextColor,
                                ),
                              ),
                              if (q.imageUrl != null) ...[
                                const SizedBox(height: 12),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.network(
                                    q.imageUrl!,
                                    height: maxW < 600 ? 160 : 220,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => Container(
                                      height: maxW < 600 ? 160 : 220,
                                      alignment: Alignment.center,
                                      color: Colors.black12,
                                      child: Text(
                                        'Image indisponible',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          color: questionTextColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // ANSWERS (always scroll-safe)
                        Expanded(
                          child: _buildAnswerArea(context, vm, q, isDark),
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

  Widget _buildAnswerArea(
    BuildContext context,
    QuizViewModel vm,
    Question q,
    bool isDark,
  ) {
    switch (q.type) {
      case QuestionType.mcq:
      case QuestionType.imageMcq:
        return ListView.separated(
          itemCount: q.options.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            return _AnswerTile(
              text: q.options[index],
              isDark: isDark,
              onTap: () {
                vm.answerCurrentQuestion(index);
                _shortAnswerController.clear();
              },
            );
          },
        );

      case QuestionType.trueFalse:
        final options = q.options.isNotEmpty
            ? q.options
            : const ['Vrai', 'Faux'];

        // ✅ Use ListView (better than Column for small screens)
        return ListView(
          children: [
            _AnswerTile(
              text: options[0],
              isDark: isDark,
              big: true,
              icon: Icons.check_circle_outline_rounded,
              onTap: () => vm.answerCurrentQuestion(0),
            ),
            const SizedBox(height: 12),
            _AnswerTile(
              text: options.length > 1 ? options[1] : 'Faux',
              isDark: isDark,
              big: true,
              icon: Icons.cancel_outlined,
              onTap: () => vm.answerCurrentQuestion(1),
            ),
          ],
        );

      case QuestionType.short:
        // ✅ Web/Desktop typing fix + scroll safe
        return TapRegion(
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          child: ListView(
            children: [
              TextField(
                controller: _shortAnswerController,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submitShort(vm),
                decoration: InputDecoration(
                  hintText: 'Écris ta réponse ici...',
                  filled: true,
                  fillColor: isDark ? Colors.white10 : Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.send_rounded),
                  label: const Text(
                    'Valider',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? const Color(0xFF1F7A4A)
                        : const Color.fromARGB(255, 80, 175, 121),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => _submitShort(vm),
                ),
              ),
            ],
          ),
        );
    }
  }

  void _submitShort(QuizViewModel vm) {
    final v = _shortAnswerController.text.trim();
    if (v.isEmpty) return;
    vm.answerShortQuestion(v);
    _shortAnswerController.clear();
  }
}

class _TimerPill extends StatelessWidget {
  final int seconds;
  const _TimerPill({required this.seconds});

  @override
  Widget build(BuildContext context) {
    final danger = seconds <= 5;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.35),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: danger ? Colors.redAccent : Colors.white24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.timer_rounded,
            size: 18,
            color: danger ? Colors.redAccent : Colors.white,
          ),
          const SizedBox(width: 6),
          Text(
            '${seconds}s',
            style: TextStyle(
              color: danger ? Colors.redAccent : Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerTile extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isDark;
  final bool big;
  final IconData? icon;

  const _AnswerTile({
    required this.text,
    required this.onTap,
    required this.isDark,
    this.big = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? const Color(0xFF1E2A23) : Colors.white;
    final fg = isDark ? Colors.white : const Color(0xFF111827);
    final border = isDark ? Colors.white12 : Colors.black12;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
        boxShadow: [
          if (!isDark)
            const BoxShadow(
              color: Color(0x22000000),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: big ? 18 : 14,
            ),
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, color: fg),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: big ? 18 : 16,
                      fontWeight: FontWeight.w900,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
