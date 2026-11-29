import 'package:flutter/material.dart';

enum ProjectLinkType { appStore, googlePlay, web }

class ProfileInfo {
  const ProfileInfo({
    required this.name,
    required this.initials,
    required this.role,
    required this.summary,
    required this.gender,
    required this.dob,
    required this.phone,
    required this.email,
    required this.address,
    required this.degree,
    required this.languages,
    required this.profileImageAsset,
  });

  final String name;
  final String initials;
  final String role;
  final String summary;
  final String gender;
  final String dob;
  final String phone;
  final String email;
  final String address;
  final String degree;
  final List<LanguageProficiency> languages;
  final String profileImageAsset;
}

class LanguageProficiency {
  const LanguageProficiency({required this.name, required this.level});

  final String name;
  final String level;
}

class ExperienceItem {
  const ExperienceItem({
    required this.role,
    required this.company,
    required this.period,
    required this.duration,
    required this.summary,
  });

  final String role;
  final String company;
  final String period;
  final String duration;
  final String summary;
}

class SkillGroup {
  const SkillGroup({required this.title, required this.skills});

  final String title;
  final List<String> skills;
}

class AiWorkflow {
  const AiWorkflow({
    required this.stack,
    required this.summary,
    required this.practices,
  });

  final String stack;
  final String summary;
  final List<String> practices;
}

class ProjectLink {
  const ProjectLink({
    required this.label,
    required this.url,
    required this.type,
  });

  final String label;
  final String url;
  final ProjectLinkType type;
}

class ProjectItem {
  const ProjectItem({
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.fallbackIcon,
    required this.links,
    this.appStoreId,
    this.logoAsset,
    this.logoUrl,
  });

  final String title;
  final String subtitle;
  final String summary;
  final IconData fallbackIcon;
  final List<ProjectLink> links;

  /// Apple App Store numeric ID used to fetch the official app icon via iTunes Lookup API.
  final String? appStoreId;

  /// Optional local asset override (e.g. assets/images/apps/1cube.png).
  final String? logoAsset;

  /// Optional direct icon/favicon URL fallback.
  final String? logoUrl;
}

class SocialLink {
  const SocialLink({required this.label, required this.url});

  final String label;
  final String url;
}
