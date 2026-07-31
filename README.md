# GRAVIBALL

Jeu Godot 4 mobile. Inverse la gravité d'un tap pour traverser un labyrinthe vertical.

## Gameplay

- **Tap / ESPACE** : inverse la gravité
- **← →** (ou glisse horizontale) : déplace la balle
- Atteins la **zone jaune** (sortie)
- Évite les **pics rouges**
- Score = temps survécu × 10 + bonus 500 si victoire

## Build local

Pas possible — machine trop faible. Le projet est conçu pour builder en CI :

```bash
git push origin main
# → GitHub Actions build l'APK automatiquement
# → Artifacts disponibles dans l'onglet Actions
```

## Structure

```
graviball/
├── project.godot          # Config projet (Godot 4.3)
├── export_presets.cfg     # Preset export Android
├── scenes/                # .tscn (main, level, wall, spike)
├── scripts/               # .gd (main, level, ball, wall, spike)
├── assets/                # icon.svg
└── .github/workflows/     # CI Android APK
```

## Statut

- [x] Repo créé
- [x] Scènes Godot écrites à la main (load_steps corrects)
- [x] Scripts GDScript (types explicites pour éviter erreurs headless)
- [x] Workflow CI configuré
- [ ] Premier build APK réussi (en attente du premier push)