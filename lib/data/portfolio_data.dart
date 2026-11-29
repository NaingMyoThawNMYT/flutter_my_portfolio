import 'package:flutter/material.dart';

import '../models/portfolio_models.dart';

class PortfolioData {
  PortfolioData._();

  static const ProfileInfo profile = ProfileInfo(
    name: 'Naing Myo Thaw',
    initials: 'NMT',
    role: 'Senior Flutter & Mobile Engineer',
    summary:
        '9+ years in mobile software engineering — 2 years as an Android engineer '
        'and 7 years specializing in Flutter across Android, iOS, Web, and hardware-integrated mPOS.',
    gender: 'Male',
    dob: '9/3/1996',
    phone: '+959950328479',
    email: 'naingmyothaw.nmyt@gmail.com',
    address: 'Dawbon City, Yangon, Myanmar',
    degree: 'B.C.Sc (Computer Science)',
    profileImageAsset: 'assets/images/profile.jpg',
    languages: [
      LanguageProficiency(name: 'Burmese', level: 'Native'),
      LanguageProficiency(name: 'English', level: 'Fluent (Professional)'),
    ],
  );

  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      role: 'Flutter Engineer',
      company: 'CubeSolutions',
      period: '2019 – Present',
      duration: '7 years',
      summary:
          'Building and maintaining production Flutter apps for Android, iOS, and Web — '
          'including fintech, payment platforms, personal finance apps, and school canteen '
          'mPOS terminals with built-in NFC, thermal printer, and scanner.',
    ),
    ExperienceItem(
      role: 'Android Engineer',
      company: 'Tara',
      period: '2017 – 2019',
      duration: '2 years',
      summary: 'Developed native Android applications with Kotlin, Java, SQL, and SQLite.',
    ),
  ];

  static const List<SkillGroup> skillGroups = [
    SkillGroup(
      title: 'Programming & Frameworks',
      skills: [
        'Dart',
        'Flutter',
        'Kotlin',
        'Java',
        'Android',
        'SQL',
        'SQLite',
        'Swift (Basic)',
      ],
    ),
    SkillGroup(
      title: 'Development Tools',
      skills: [
        'Git',
        'GitLab',
        'GitHub',
        'Postman',
        'VS Code',
        'Android Studio',
        'Xcode',
      ],
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      title: '1Cube',
      subtitle: 'iOS · Android · Web',
      summary: 'Cross-platform digital lifestyle and rewards ecosystem across mobile and web.',
      appStoreId: '1485346259',
      logoAsset: 'assets/images/apps/1cube.png',
      logoUrl: 'https://www.google.com/s2/favicons?domain=web.1cube.my&sz=128',
      fallbackIcon: Icons.apps_outlined,
      links: [
        ProjectLink(
          label: 'App Store',
          url: 'https://apps.apple.com/my/app/1cube/id1485346259',
          type: ProjectLinkType.appStore,
        ),
        ProjectLink(
          label: 'Google Play',
          url: 'https://play.google.com/store/apps/details?id=com.qbayar.onecubeapp',
          type: ProjectLinkType.googlePlay,
        ),
        ProjectLink(
          label: 'Web',
          url: 'https://web.1cube.my/',
          type: ProjectLinkType.web,
        ),
      ],
    ),
    ProjectItem(
      title: 'QBayar',
      subtitle: 'iOS · Android',
      summary:
          'Digital payment and fintech mobile application for iOS and Android.',
      appStoreId: '1387191181',
      logoAsset: 'assets/images/apps/qbayar.png',
      fallbackIcon: Icons.account_balance_wallet_outlined,
      links: [
        ProjectLink(
          label: 'App Store',
          url: 'https://apps.apple.com/my/app/qbayar/id1387191181',
          type: ProjectLinkType.appStore,
        ),
        ProjectLink(
          label: 'Google Play',
          url: 'https://play.google.com/store/apps/details?id=com.qbayar.app2',
          type: ProjectLinkType.googlePlay,
        ),
      ],
    ),
    ProjectItem(
      title: 'TPay Pro',
      subtitle: 'iOS · Android',
      summary:
          'Mobile payment platform for merchants and everyday transactions.',
      appStoreId: '1542071404',
      logoAsset: 'assets/images/apps/tpay_pro.png',
      fallbackIcon: Icons.credit_card_outlined,
      links: [
        ProjectLink(
          label: 'App Store',
          url: 'https://apps.apple.com/bh/app/tpay-pro/id1542071404',
          type: ProjectLinkType.appStore,
        ),
        ProjectLink(
          label: 'Google Play',
          url: 'https://play.google.com/store/apps/details?id=com.seniaroma.tpay_pro',
          type: ProjectLinkType.googlePlay,
        ),
      ],
    ),
    ProjectItem(
      title: 'Flutter Money Manager',
      subtitle: 'Android',
      summary: 'Personal expense tracker and budgeting app with local SQLite storage.',
      logoAsset: 'assets/images/apps/flutter_money_manager.png',
      fallbackIcon: Icons.pie_chart_outline_rounded,
      links: [
        ProjectLink(
          label: 'Google Play',
          url: 'https://play.google.com/store/apps/details?id=com.then.flutter_money_manager',
          type: ProjectLinkType.googlePlay,
        ),
      ],
    ),
    ProjectItem(
      title: 'MyFren',
      subtitle: 'Web Application',
      summary: 'Responsive web application platform.',
      logoAsset: 'assets/images/apps/myfren.png',
      logoUrl:
          'https://www.google.com/s2/favicons?domain=web.myfren.app&sz=128',
      fallbackIcon: Icons.language_rounded,
      links: [
        ProjectLink(
          label: 'Web',
          url: 'https://web.myfren.app/',
          type: ProjectLinkType.web,
        ),
      ],
    ),
    ProjectItem(
      title: 'School Canteen mPOS',
      subtitle: 'Hardware · NFC · Printer · Scanner',
      summary: 'Point-of-sale terminal app built with native NFC reader, thermal receipt printer, and barcode scanner for school canteens.',
      fallbackIcon: Icons.point_of_sale_outlined,
      links: [],
    ),
  ];

  static const AiWorkflow aiWorkflow = AiWorkflow(
    stack: 'Google Stitch + Antigravity + MCP',
    summary:
        'Applies Google AI to Flutter development using structured governance files '
        '(AGENTS.md, TASKS.md, and specification docs) to guide AI under clear '
        'engineering principles and iterative self-improvement.',
    practices: [
      'Google AI',
      'Google Stitch',
      'Antigravity',
      'MCP',
      'AGENTS.md',
      'TASKS.md',
      'Spec-Driven Docs',
    ],
  );

  // Update with your real GitHub / LinkedIn URLs.
  static const List<SocialLink> socialLinks = [
    SocialLink(label: 'GitHub', url: 'https://github.com/NaingMyoThawNMYT'),
    SocialLink(
      label: 'LinkedIn',
      url: 'https://www.linkedin.com/in/naingmyothaw',
    ),
  ];

  static String buildPlainTextResume() {
    final b = StringBuffer()
      ..writeln('${profile.name} — ${profile.role}')
      ..writeln('${profile.address} | ${profile.phone} | ${profile.email}')
      ..writeln(
        'DOB: ${profile.dob} | Gender: ${profile.gender} | Degree: ${profile.degree}',
      )
      ..writeln()
      ..writeln(profile.summary)
      ..writeln()
      ..writeln('EXPERIENCE');
    for (final e in experiences) {
      b.writeln(
        '- ${e.role} @ ${e.company} (${e.period}, ${e.duration}): ${e.summary}',
      );
    }
    b.writeln();
    b.writeln('SKILLS');
    for (final g in skillGroups) {
      b.writeln('- ${g.title}: ${g.skills.join(', ')}');
    }
    b.writeln();
    b.writeln('AI-ASSISTED ENGINEERING (${aiWorkflow.stack})');
    b.writeln('- ${aiWorkflow.summary}');
    b.writeln('- Stack & Practices: ${aiWorkflow.practices.join(', ')}');
    b.writeln();
    b.writeln('LANGUAGES');
    b.writeln(
      profile.languages.map((l) => '${l.name} (${l.level})').join(', '),
    );
    b.writeln();
    b.writeln('PROJECTS (@CubeSolutions)');
    for (final p in projects) {
      final urls = p.links.map((l) => '${l.label}: ${l.url}').join(' | ');
      b.writeln(
        '- ${p.title}: ${p.summary}${urls.isNotEmpty ? ' [$urls]' : ''}',
      );
    }
    return b.toString().trim();
  }
}
