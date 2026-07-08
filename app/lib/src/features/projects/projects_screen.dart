import 'package:flutter/material.dart';

import '../../core/i18n/app_scope.dart';
import '../../core/models/profile.dart';
import '../../core/widgets/entrance.dart';
import '../../core/widgets/screen_header.dart';
import 'widgets/project_card.dart';

/// Projects: shipped apps with store links.
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    const projects = ProfileData.projects;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Entrance(
          child: ScreenHeader(
            eyebrow: strings.projectsEyebrow,
            title: strings.projectsTitle,
          ),
        ),
        const SizedBox(height: 18),
        for (var i = 0; i < projects.length; i++) ...[
          if (i > 0) const SizedBox(height: 14),
          Entrance(
            delayMs: 80 + i * 90,
            child: ProjectCard(project: projects[i]),
          ),
        ],
      ],
    );
  }
}
