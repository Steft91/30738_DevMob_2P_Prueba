import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/character_viewmodels.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  static const Color _backgroundColor = Color(0xFF071C14);
  static const Color _surfaceColor = Color(0xFF10291F);
  static const Color _surfaceLightColor = Color(0xFF163C2D);
  static const Color _primaryGreen = Color(0xFF55D98B);
  static const Color _softGreen = Color(0xFFA8F0C4);
  static const Color _mutedGreen = Color(0xFF8FB8A2);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CharacterViewModels>().loadCharacters();
    });
  }

  @override
  Widget build(BuildContext context) {
    //obtencion del viewmodel
    final wm = Provider.of<CharacterViewModels>(context);

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Rick and Morty',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.2),
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: _surfaceColor,
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0B3D2B), Color(0xFF10291F)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Container(
            height: 3,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [_primaryGreen, Color(0xFF1B7F50)],
              ),
            ),
          ),
        ),
      ),
      body: Builder(
        builder: (context) {
          if (wm.loading) {
            return const Center(
              child: CircularProgressIndicator(color: _primaryGreen),
            );
          }

          if (wm.errorMessage != null) {
            return Center(
              child: Text(
                wm.errorMessage!,
                style: const TextStyle(color: _softGreen, fontSize: 16),
              ),
            );
          }

          if (wm.characters.isEmpty) {
            return const Center(
              child: Text(
                'No hay personajes para mostrar',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final isPhone = width < 600;
              final crossAxisCount = width >= 1000
                  ? 4
                  : width >= 700
                  ? 3
                  : 2;
              final cardAspectRatio = width >= 1000
                  ? 0.72
                  : width >= 700
                  ? 0.66
                  : 0.52;
              final cardPadding = isPhone ? 10.0 : 14.0;
              final titleFontSize = isPhone ? 17.0 : 22.0;
              final speciesFontSize = isPhone ? 13.0 : 15.0;
              final statusFontSize = isPhone ? 11.0 : 12.0;
              final statusPadding = isPhone
                  ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
                  : const EdgeInsets.symmetric(horizontal: 10, vertical: 5);
              final statusPosition = isPhone ? 8.0 : 12.0;

              return GridView.builder(
                padding: EdgeInsets.all(isPhone ? 10 : 16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: isPhone ? 10 : 16,
                  mainAxisSpacing: isPhone ? 12 : 16,
                  childAspectRatio: cardAspectRatio,
                ),
                itemCount: wm.characters.length,
                itemBuilder: (_, index) {
                  final p = wm.characters[index];
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: _surfaceLightColor.withValues(alpha: 0.85),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.32),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(1),
                    child: Material(
                      color: _surfaceColor,
                      borderRadius: BorderRadius.circular(14),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        splashColor: _primaryGreen.withValues(alpha: 0.14),
                        highlightColor: _primaryGreen.withValues(alpha: 0.08),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            "/detalle",
                            arguments: p,
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                AspectRatio(
                                  aspectRatio: 16 / 9,
                                  child: Image.network(
                                    p.imageUrl,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Center(
                                        child: Icon(
                                          Icons.image_not_supported,
                                          color: _softGreen,
                                          size: 48,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Positioned.fill(
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.transparent,
                                          _backgroundColor.withValues(
                                            alpha: 0.52,
                                          ),
                                        ],
                                        begin: Alignment.center,
                                        end: Alignment.bottomCenter,
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: statusPosition,
                                  bottom: statusPosition,
                                  child: Container(
                                    padding: statusPadding,
                                    decoration: BoxDecoration(
                                      color: _backgroundColor.withValues(
                                        alpha: 0.82,
                                      ),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: _primaryGreen.withValues(
                                          alpha: 0.36,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            color: _statusColor(p.status),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          p.status,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: statusFontSize,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(cardPadding),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: titleFontSize,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      p.species,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: _softGreen,
                                        fontSize: speciesFontSize,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: isPhone ? 12 : 18),
                                    _InfoText(
                                      label: 'Last known location',
                                      value: p.locationName,
                                      compact: isPhone,
                                    ),
                                    SizedBox(height: isPhone ? 10 : 16),
                                    _InfoText(
                                      label: 'First seen in',
                                      value: p.firstSeen,
                                      compact: isPhone,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Color _statusColor(String status) {
    if (status == 'Alive') {
      return Colors.green;
    }

    if (status == 'Dead') {
      return Colors.red;
    }

    return Colors.grey;
  }
}

class _InfoText extends StatelessWidget {
  final String label;
  final String value;
  final bool compact;

  const _InfoText({
    required this.label,
    required this.value,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: HomePageState._mutedGreen,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: compact ? 13 : 15,
            height: 1.25,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
