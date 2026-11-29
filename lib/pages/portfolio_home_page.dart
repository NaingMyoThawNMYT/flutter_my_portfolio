import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import '../utils/launcher_helper.dart';
import '../widgets/app_logo.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/resume_sheet.dart';

/// Single-page, zero-tab, minimalist black-and-white Material 3 portfolio.
class PortfolioHomePage extends StatelessWidget {
  const PortfolioHomePage({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 720;
    final profile = PortfolioData.profile;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 40 : 20,
            vertical: isWide ? 44 : 24,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 840),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Minimal top utility bar (no tabs, no bottom bar)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'PORTFOLIO',
                        style: theme.textTheme.labelSmall?.copyWith(
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w700,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextButton(
                            onPressed: () => showResumeModal(context),
                            style: TextButton.styleFrom(
                              foregroundColor: colors.onSurface,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                            child: const Text(
                              'CV',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            onPressed: onToggleTheme,
                            tooltip: isDark
                                ? 'Switch to white background'
                                : 'Switch to black background',
                            icon: Icon(
                              isDark
                                  ? Icons.light_mode_outlined
                                  : Icons.dark_mode_outlined,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // 1. Header / Profile Intro
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProfileAvatar(
                          imageAsset: profile.profileImageAsset,
                          initials: profile.initials,
                          size: 84,
                        ),
                        const SizedBox(width: 24),
                        Expanded(child: _HeaderText(profile: profile)),
                      ],
                    )
                  else ...[
                    ProfileAvatar(
                      imageAsset: profile.profileImageAsset,
                      initials: profile.initials,
                      size: 72,
                    ),
                    const SizedBox(height: 18),
                    _HeaderText(profile: profile),
                  ],
                  const SizedBox(height: 22),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      FilledButton(
                        onPressed: () => LauncherHelper.openUrl(
                          context,
                          'mailto:${profile.email}',
                        ),
                        child: const Text('Email'),
                      ),
                      OutlinedButton(
                        onPressed: () => LauncherHelper.openUrl(
                          context,
                          'tel:${profile.phone}',
                        ),
                        child: const Text('Call'),
                      ),
                      OutlinedButton(
                        onPressed: () => LauncherHelper.copyToClipboard(
                          context,
                          value: profile.email,
                          label: 'Email',
                        ),
                        child: const Text('Copy Email'),
                      ),
                      OutlinedButton(
                        onPressed: () => LauncherHelper.copyToClipboard(
                          context,
                          value: profile.phone,
                          label: 'Phone',
                        ),
                        child: const Text('Copy Phone'),
                      ),
                    ],
                  ),

                  const _Hairline(),

                  // 2. Profile Details & Languages (single clean block)
                  const _SectionLabel('PROFILE'),
                  const SizedBox(height: 16),
                  _InfoGrid(isWide: isWide, profile: profile),

                  const _Hairline(),

                  // 3. Experience
                  const _SectionLabel('EXPERIENCE'),
                  const SizedBox(height: 16),
                  ...List.generate(PortfolioData.experiences.length, (index) {
                    final exp = PortfolioData.experiences[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == PortfolioData.experiences.length - 1
                            ? 0
                            : 22,
                      ),
                      child: _ExperienceRow(item: exp, isWide: isWide),
                    );
                  }),

                  const _Hairline(),

                  // 4. Skills & Tools
                  const _SectionLabel('SKILLS & TOOLS'),
                  const SizedBox(height: 16),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (
                          int i = 0;
                          i < PortfolioData.skillGroups.length;
                          i++
                        ) ...[
                          Expanded(
                            child: _SkillColumn(
                              group: PortfolioData.skillGroups[i],
                            ),
                          ),
                          if (i == 0) const SizedBox(width: 28),
                        ],
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (
                          int i = 0;
                          i < PortfolioData.skillGroups.length;
                          i++
                        ) ...[
                          _SkillColumn(group: PortfolioData.skillGroups[i]),
                          if (i == 0) const SizedBox(height: 20),
                        ],
                      ],
                    ),

                  const _Hairline(),

                  // 4b. AI-Assisted Engineering
                  const _SectionLabel('AI-ASSISTED ENGINEERING'),
                  const SizedBox(height: 14),
                  const _AiWorkflowBlock(workflow: PortfolioData.aiWorkflow),

                  const _Hairline(),

                  // 5. Worked Apps & Projects (@ CubeSolutions)
                  const _SectionLabel('WORKED APPS — CUBESOLUTIONS'),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth >= 640 ? 2 : 1;
                      const gap = 14.0;
                      final cardWidth =
                          (constraints.maxWidth - (gap * (cols - 1))) / cols;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: PortfolioData.projects
                            .map(
                              (project) => SizedBox(
                                width: cardWidth,
                                child: _ProjectTile(project: project),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),

                  const _Hairline(),

                  // 6. Links & Footer
                  Wrap(
                    spacing: 20,
                    runSpacing: 10,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Wrap(
                        spacing: 16,
                        runSpacing: 8,
                        children: PortfolioData.socialLinks
                            .map(
                              (social) => InkWell(
                                onTap: () =>
                                    LauncherHelper.openUrl(context, social.url),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  child: Text(
                                    '${social.label} ↗',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      Text(
                        '© ${DateTime.now().year} ${profile.name}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText({required this.profile});

  final ProfileInfo profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          profile.name,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          profile.role,
          style: theme.textTheme.titleMedium?.copyWith(
            color: colors.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          profile.summary,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _Hairline extends StatelessWidget {
  const _Hairline();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Divider(
        height: 1,
        thickness: 1,
        color: Theme.of(context).colorScheme.outlineVariant,
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.labelSmall?.copyWith(
        letterSpacing: 1.8,
        fontWeight: FontWeight.w700,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.isWide, required this.profile});

  final bool isWide;
  final ProfileInfo profile;

  @override
  Widget build(BuildContext context) {
    final entries = [
      ('Degree', profile.degree),
      ('Location', profile.address),
      ('Email', profile.email),
      ('Phone', profile.phone),
      ('Date of Birth', profile.dob),
      ('Gender', profile.gender),
      (
        'Languages',
        profile.languages.map((l) => '${l.name} (${l.level})').join(' · '),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = isWide ? 2 : 1;
        const gap = 16.0;
        final itemWidth = (constraints.maxWidth - (gap * (cols - 1))) / cols;

        return Wrap(
          spacing: gap,
          runSpacing: 14,
          children: entries.map((e) {
            final theme = Theme.of(context);
            return SizedBox(
              width: itemWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    e.$1,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  SelectableText(
                    e.$2,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _ExperienceRow extends StatelessWidget {
  const _ExperienceRow({required this.item, required this.isWide});

  final ExperienceItem item;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 4,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '${item.role} — ${item.company}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${item.period} · ${item.duration}',
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          item.summary,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.55,
          ),
        ),
      ],
    );
  }
}

class _AiWorkflowBlock extends StatelessWidget {
  const _AiWorkflowBlock({required this.workflow});

  final AiWorkflow workflow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Workflow — ${workflow.stack}',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          workflow.summary,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: workflow.practices.map((item) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Text(
                item,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _SkillColumn extends StatelessWidget {
  const _SkillColumn({required this.group});

  final SkillGroup group;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          group.title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: group.skills.map((skill) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Text(
                skill,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile({required this.project});

  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppLogo(project: project, size: 44),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        project.subtitle,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              project.summary,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.55,
              ),
            ),
            if (project.links.isNotEmpty) ...[
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: project.links.map((link) {
                  return InkWell(
                    onTap: () => LauncherHelper.openUrl(context, link.url),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: colors.outline),
                      ),
                      child: Text(
                        '${link.label} ↗',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
