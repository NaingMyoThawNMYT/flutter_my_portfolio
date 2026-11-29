import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../utils/launcher_helper.dart';

Future<void> showResumeModal(BuildContext context) {
  final isCompact = MediaQuery.sizeOf(context).width < 600;
  if (isCompact) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: _buildSheetContent,
      ),
    );
  }

  return showDialog<void>(
    context: context,
    builder: (_) => Dialog(
      insetPadding: const EdgeInsets.all(32),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 740),
        child: const _ResumeContent(),
      ),
    ),
  );
}

Widget _buildSheetContent(BuildContext context, ScrollController controller) {
  return _ResumeContent(scrollController: controller);
}

class _ResumeContent extends StatelessWidget {
  const _ResumeContent({this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final profile = PortfolioData.profile;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'CURRICULUM VITAE',
                  style: theme.textTheme.labelMedium?.copyWith(
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              OutlinedButton(
                onPressed: () => LauncherHelper.copyToClipboard(
                  context,
                  value: PortfolioData.buildPlainTextResume(),
                  label: 'CV text',
                ),
                child: const Text('Copy CV'),
              ),
              const SizedBox(width: 4),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
                tooltip: 'Close',
              ),
            ],
          ),
        ),
        Divider(height: 1, color: colors.outlineVariant),
        Expanded(
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.all(24),
            children: [
              SelectableText(
                PortfolioData.buildPlainTextResume(),
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
              ),
              const SizedBox(height: 16),
              Text(
                '${profile.name} · ${profile.email}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
