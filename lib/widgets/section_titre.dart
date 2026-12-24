import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SectionTitre extends StatelessWidget {
  const SectionTitre({super.key});

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final texte = Theme.of(context).textTheme;
    final hautEcran = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
        child: SizedBox(
          height: 320,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/images/couverture.png', fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      couleurs.scrim.withValues(alpha: 0.9),
                      couleurs.scrim.withValues(alpha: 0.4),
                      couleurs.scrim.withValues(alpha: 0.2),
                    ],
                    stops: const [0, 0.5, 1],
                  ),
                ),
              ),
              Positioned(
                top: hautEcran + 12,
                left: 20,
                child: Material(
                  color: couleurs.surfaceContainerLowest.withValues(
                    alpha: 0.95,
                  ),
                  elevation: 3,
                  shape: const CircleBorder(),
                  child: IconButton(
                    tooltip: 'Ouvrir le menu',
                    icon: const Icon(Icons.menu),
                    color: couleurs.onSurface,
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
              ),
              Positioned(
                top: hautEcran + 18,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: ShapeDecoration(
                    color: couleurs.primary,
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    'Édition du jour',
                    style: texte.labelMedium?.copyWith(
                      color: couleurs.onPrimary,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 24,
                child: Text(
                  'Bienvenue au Magazine Infos',
                  style: texte.displaySmall?.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
