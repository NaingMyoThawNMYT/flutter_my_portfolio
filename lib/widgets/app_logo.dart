import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../models/portfolio_models.dart';

/// Displays an app's official App Store / Play Store logo when available,
/// falling back cleanly to a minimalist monochrome Material icon.
///
/// Resolution order:
/// 1. Local bundled asset (`project.logoAsset`, e.g. `assets/images/apps/1cube.png`)
/// 2. Live App Store icon via Apple's iTunes Lookup API (`project.appStoreId`)
/// 3. Direct logo / favicon URL (`project.logoUrl`)
/// 4. Monochrome fallback icon (`project.fallbackIcon`)
class AppLogo extends StatefulWidget {
  const AppLogo({super.key, required this.project, this.size = 44});

  final ProjectItem project;
  final double size;

  @override
  State<AppLogo> createState() => _AppLogoState();
}

class _AppLogoState extends State<AppLogo> {
  static final Map<String, String?> _itunesIconCache = {};
  bool _hasLocalAsset = false;
  String? _resolvedNetworkUrl;

  @override
  void initState() {
    super.initState();
    _resolveLogo();
  }

  Future<void> _resolveLogo() async {
    final asset = widget.project.logoAsset;
    if (asset != null) {
      try {
        await rootBundle.load(asset);
        if (mounted) {
          setState(() => _hasLocalAsset = true);
        }
        return;
      } catch (_) {
        // Asset not bundled locally; continue to live store lookup.
      }
    }

    final appStoreId = widget.project.appStoreId;
    if (appStoreId != null && appStoreId.isNotEmpty) {
      if (_itunesIconCache.containsKey(appStoreId)) {
        if (mounted) {
          setState(
            () => _resolvedNetworkUrl =
                _itunesIconCache[appStoreId] ?? widget.project.logoUrl,
          );
        }
        return;
      }
      for (final country in ['my', 'bh', 'us']) {
        try {
          final uri = Uri.parse(
            'https://itunes.apple.com/lookup?id=$appStoreId&country=$country',
          );
          final response = await http.get(uri);
          if (response.statusCode == 200) {
            final jsonMap = jsonDecode(response.body) as Map<String, dynamic>;
            final results = jsonMap['results'] as List<dynamic>?;
            if (results != null && results.isNotEmpty) {
              final item = results.first as Map<String, dynamic>;
              final artwork =
                  (item['artworkUrl512'] ?? item['artworkUrl100']) as String?;
              if (artwork != null) {
                _itunesIconCache[appStoreId] = artwork;
                if (mounted) {
                  setState(() => _resolvedNetworkUrl = artwork);
                }
                return;
              }
            }
          }
        } catch (_) {
          // Ignore and try fallback.
        }
      }
      _itunesIconCache[appStoreId] = null;
    }

    if (mounted && widget.project.logoUrl != null) {
      setState(() => _resolvedNetworkUrl = widget.project.logoUrl);
    }
  }

  Widget _buildFallback(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: colors.outlineVariant),
      ),
      alignment: Alignment.center,
      child: Icon(
        widget.project.fallbackIcon,
        size: widget.size * 0.48,
        color: colors.onSurface,
      ),
    );
  }

  Widget _wrapImage(BuildContext context, Widget child) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final asset = widget.project.logoAsset;
    if (_hasLocalAsset && asset != null) {
      return _wrapImage(
        context,
        Image.asset(
          asset,
          width: widget.size,
          height: widget.size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallback(context),
        ),
      );
    }

    final url = _resolvedNetworkUrl;
    if (url != null) {
      return _wrapImage(
        context,
        Image.network(
          url,
          width: widget.size,
          height: widget.size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallback(context),
        ),
      );
    }

    return _buildFallback(context);
  }
}
