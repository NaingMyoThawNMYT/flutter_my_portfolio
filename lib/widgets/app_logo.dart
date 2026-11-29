import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/portfolio_models.dart';

/// Displays an app's official App Store / Play Store logo when available,
/// falling back cleanly to a minimalist monochrome Material icon.
///
/// Resolution order:
/// 1. Local asset (`project.logoAsset`, e.g. `assets/images/apps/1cube.png`)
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
  String? _resolvedNetworkUrl;

  @override
  void initState() {
    super.initState();
    _resolveStoreLogo();
  }

  Future<void> _resolveStoreLogo() async {
    final appStoreId = widget.project.appStoreId;
    if (appStoreId != null && appStoreId.isNotEmpty) {
      if (_itunesIconCache.containsKey(appStoreId)) {
        _resolvedNetworkUrl =
            _itunesIconCache[appStoreId] ?? widget.project.logoUrl;
        return;
      }
      try {
        final uri = Uri.parse(
          'https://itunes.apple.com/lookup?id=$appStoreId&country=my',
        );
        final response = await http
            .get(uri)
            .timeout(const Duration(seconds: 6));
        if (response.statusCode == 200) {
          final jsonMap = jsonDecode(response.body) as Map<String, dynamic>;
          final results = jsonMap['results'] as List<dynamic>?;
          if (results != null && results.isNotEmpty) {
            final item = results.first as Map<String, dynamic>;
            final artwork =
                (item['artworkUrl512'] ?? item['artworkUrl100']) as String?;
            _itunesIconCache[appStoreId] = artwork;
            if (mounted && artwork != null) {
              setState(() => _resolvedNetworkUrl = artwork);
              return;
            }
          }
        }
      } catch (_) {
        _itunesIconCache[appStoreId] = null;
      }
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

  Widget _buildNetworkOrFallback(BuildContext context) {
    final url = _resolvedNetworkUrl ?? widget.project.logoUrl;
    if (url == null) return _buildFallback(context);

    final colors = Theme.of(context).colorScheme;
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.network(
        url,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _buildFallback(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final asset = widget.project.logoAsset;
    final colors = Theme.of(context).colorScheme;

    if (asset != null) {
      return Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: colors.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          asset,
          width: widget.size,
          height: widget.size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildNetworkOrFallback(context),
        ),
      );
    }

    return _buildNetworkOrFallback(context);
  }
}
