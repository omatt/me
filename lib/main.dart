import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const MyApp());

const _background = Color(0xFF111613);
const _surface = Color(0xFF1A221D);
const _border = Color(0xFF344238);
const _accent = Color(0xFFBDE69B);
const _foreground = Color(0xFFF0F4ED);
const _muted = Color(0xFFB8C6B9);
const _bio =
    'I build cross-platform apps '
    'and enjoys exploring open-source tech and latest computing trends. '
    'Enjoys tinkering stuff and mechanical keyboards.';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Omatt',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: _accent,
          surface: _surface,
          onSurface: _foreground,
        ),
        scaffoldBackgroundColor: _background,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  static const _links = [
    _ProfileLink(
      label: 'GitHub',
      icon: MdiIcons.github,
      url: 'https://github.com/omatt',
    ),
    _ProfileLink(
      label: 'Stack Overflow',
      icon: MdiIcons.stackOverflow,
      url: 'https://stackoverflow.com/users/2497859/omatt',
    ),
    _ProfileLink(
      label: 'LinkedIn',
      icon: MdiIcons.linkedin,
      url: 'https://linkedin.com/in/omarmatthewreyes',
    ),
    _ProfileLink(
      label: 'Published Apps',
      icon: MdiIcons.googlePlay,
      url: 'https://play.google.com/store/apps/developer?id=Omatt',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1024),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 740;
                  final columns = switch (constraints.maxWidth) {
                    >= 880 => 4,
                    >= 430 => 2,
                    _ => 1,
                  };
                  const gap = 12.0;
                  final linkWidth =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;

                  return Padding(
                    padding: EdgeInsets.only(top: wide ? 44 : 24, bottom: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'omatt.',
                          style: TextStyle(
                            color: _accent,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                          ),
                        ),
                        SizedBox(height: wide ? 44 : 24),
                        _ProfileCard(wide: wide),
                        SizedBox(height: wide ? 34 : 24),
                        Semantics(
                          header: true,
                          child: const Text(
                            'Find me online',
                            style: TextStyle(
                              color: _foreground,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: gap,
                          runSpacing: gap,
                          children: [
                            for (final link in _links)
                              SizedBox(width: linkWidth, child: link),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SOFTWARE DEVELOPER',
          style: TextStyle(
            color: _accent,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.2,
          ),
        ),
        const SizedBox(height: 14),
        Semantics(
          header: true,
          child: Text(
            'Omar Matthew',
            style: TextStyle(
              color: _foreground,
              fontSize: wide ? 64 : 43,
              fontWeight: FontWeight.w800,
              height: 1.04,
              letterSpacing: wide ? -3.2 : -1.6,
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          _bio,
          style: TextStyle(color: _muted, fontSize: 17, height: 1.6),
        ),
      ],
    );

    final portrait = ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        aspectRatio: 1,
        child: Image.asset(
          'assets/omarmatthew.jpeg',
          fit: BoxFit.cover,
          semanticLabel: 'Portrait of Omar Matthew',
        ),
      ),
    );

    return Container(
      padding: EdgeInsets.all(wide ? 40 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF25372A), _surface],
        ),
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(28),
      ),
      child:
          wide
              ? Row(
                children: [
                  Expanded(flex: 3, child: intro),
                  const SizedBox(width: 40),
                  Expanded(flex: 2, child: portrait),
                ],
              )
              : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 176),
                    child: portrait,
                  ),
                  const SizedBox(height: 24),
                  intro,
                ],
              ),
    );
  }
}

class _ProfileLink extends StatelessWidget {
  const _ProfileLink({
    required this.label,
    required this.icon,
    required this.url,
  });

  final String label;
  final IconData icon;
  final String url;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: _foreground,
        backgroundColor: _surface,
        overlayColor: _accent,
        minimumSize: const Size.fromHeight(64),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        side: const BorderSide(color: _border),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
      ),
      onPressed: () async {
        final launched = await launchUrl(Uri.parse(url));
        if (!launched && context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Could not open $label.')));
        }
      },
      child: Row(
        children: [
          Icon(icon, size: 22, color: _accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.arrow_outward_rounded, size: 16, color: _muted),
        ],
      ),
    );
  }
}
