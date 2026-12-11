import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ProjectsSection extends StatelessComponent {
  const ProjectsSection({super.key});

  static const _github = 'https://github.com/Lakshanediri';
  static const _campusLive = 'https://campus-matrix-project-2-0-kjm2.vercel.app';

  @override
  Component build(BuildContext context) {
    return section(id: 'projects', classes: 'section projects', [
      div(classes: 'wrap', [
        div(classes: 'section-head', [
          div([
            p(classes: 'eyebrow', [.text('Selected work')]),
            h2([
              .text('Featured '),
              em([.text('engineering')]),
              .text(' projects'),
            ]),
          ]),
          span(classes: 'verified-pill', [
            span(classes: 'i i-check', []),
            .text('Full-stack · backend · mobile'),
          ]),
        ]),
        div(classes: 'feature-grid', [
          _campusMatrixCard(),
          _pitchFinderCard(),
          _procutCard(),
        ]),
        div(classes: 'compact-grid', [
          for (final project in _compactProjects) _compactCard(project),
        ]),
      ]),
    ]);
  }

  static Component _campusMatrixCard() {
    return article(classes: 'feature feature--spotlight', [
      _featureTop(
        icon: 'i-layers',
        title: 'CampusMatrix 2.0',
        subtitle: 'Full-stack campus platform · MERN',
        badges: const [('Live', true), ('TypeScript', false), ('MongoDB', false)],
      ),
      div(classes: 'app-preview app-preview--shots', [
        a(
          href: _campusLive,
          classes: 'shot shot--main',
          attributes: const {
            'target': '_blank',
            'rel': 'noopener',
            'aria-label': 'Open the live CampusMatrix site',
          },
          [
            div(classes: 'shot-bar', [
              span(classes: 'shot-dots', [
                for (var i = 0; i < 3; i++) span([]),
              ]),
              span(classes: 'shot-url', [
                .text('campus-matrix-project-2-0.vercel.app'),
              ]),
              span(classes: 'shot-live', [.text('Live')]),
            ]),
            img(
              src: 'images/projects/campusmatrix-hero.webp',
              alt:
                  'CampusMatrix landing page in dark mode — “Your entire campus, '
                  'in one brilliant hub.”',
              attributes: const {
                'width': '1140',
                'height': '838',
                'loading': 'lazy',
                'decoding': 'async',
              },
            ),
          ],
        ),
      ]),
      p(classes: 'feature-copy', [
        .text('A full-stack campus platform built on the '),
        strong([.text('MERN stack')]),
        .text(
          '. A React + TypeScript client consumes an Express REST API backed by '
          'MongoDB — covering AI study tools, deadlines, a resource library and '
          'role-based dashboards, with JWT auth and file uploads. Live on Vercel.',
        ),
      ]),
      div(classes: 'metrics', [
        _metric('12+', 'REST endpoints'),
        _metric('03', 'User roles'),
        _metric('MERN', 'Core stack'),
      ]),
      _featureFoot(
        liveUrl: _campusLive,
        tags: const ['React', 'TypeScript', 'Node.js', 'Express', 'MongoDB'],
      ),
    ]);
  }

  static Component _pitchFinderCard() {
    return article(classes: 'feature', [
      _featureTop(
        icon: 'i-bolt',
        iconClass: 'app-icon violet',
        title: 'Pitch Finder',
        subtitle: 'Cross-platform app · Supabase Postgres',
        badges: const [('Flutter', false), ('Supabase', false), ('In progress', true)],
      ),
      div(classes: 'app-preview', [
        span(classes: 'scan', attributes: {'aria-hidden': 'true'}, const []),
        span(classes: 'preview-tag', [.text('Pitch Finder · live')]),
        span(classes: 'preview-status', [.text('In sync')]),
        div(
          classes: 'wallet',
          attributes: {'aria-hidden': 'true'},
          [
            div(classes: 'wallet-card', [
              div(classes: 'wc-label', [.text('Active listings')]),
              div(classes: 'wc-balance', [.text('156')]),
              div(classes: 'wc-row', [
                span([.text('Colombo · 2.4 km')]),
                span(classes: 'wc-chip', []),
              ]),
            ]),
            div(classes: 'wallet-spark', [
              for (var i = 0; i < 6; i++) span([]),
            ]),
            span(classes: 'cash-pill', [
              span(classes: 'i i-check', []),
              .text('Postgres live'),
            ]),
          ],
        ),
      ]),
      p(classes: 'feature-copy', [
        .text('A cross-platform Flutter app backed by '),
        strong([.text('Supabase Postgres')]),
        .text(
          '. Listings live in a normalised schema with row-level security, an '
          'H3 geospatial index for fast proximity search, and offline caching '
          'for unreliable networks.',
        ),
      ]),
      div(classes: 'metrics', [
        _metric('Postgres', 'Data layer'),
        _metric('H3', 'Geospatial index'),
        _metric('Cache', 'Offline reads'),
      ]),
      _featureFoot(
        tags: const ['Flutter', 'Dart', 'Supabase', 'PostgreSQL', 'H3'],
      ),
    ]);
  }

  static Component _procutCard() {
    return article(classes: 'feature', [
      _featureTop(
        icon: 'i-clock',
        title: 'ProCutNation',
        subtitle: 'Native Android app · sensors & services',
        badges: const [('Java', false), ('Android', false), ('University', true)],
      ),
      div(classes: 'app-preview', [
        span(classes: 'scan', attributes: {'aria-hidden': 'true'}, const []),
        span(classes: 'preview-tag', [.text('ProCutNation · focus')]),
        span(classes: 'preview-status', [.text('Timer on')]),
        div(
          classes: 'vault',
          attributes: {'aria-hidden': 'true'},
          [
            span(classes: 'ring r1', []),
            span(classes: 'ring r2', []),
            span(classes: 'ring r3', []),
            span(classes: 'core', [span(classes: 'i i-clock', [])]),
            span(classes: 'keychip a', [
              span(classes: 'i i-check', []),
              .text('Light sensor'),
            ]),
            span(classes: 'keychip b', [.text('Background task')]),
          ],
        ),
      ]),
      p(classes: 'feature-copy', [
        .text('A native Android app that helps students beat procrastination: a '),
        strong([.text('Pomodoro timer')]),
        .text(
          ' with hardware light-sensor integration, lifecycle-aware background '
          'state, and Google Maps study spots nearby.',
        ),
      ]),
      div(classes: 'metrics', [
        _metric('Sensor', 'Hardware input'),
        _metric('Service', 'Background state'),
        _metric('Maps', 'Places API'),
      ]),
      _featureFoot(
        tags: const ['Java', 'Android SDK', 'Sensors', 'Google Maps'],
      ),
    ]);
  }

  static Component _featureTop({
    required String icon,
    required String title,
    required String subtitle,
    required List<(String, bool)> badges,
    String iconClass = 'app-icon',
  }) {
    return div(classes: 'feature-top', [
      span(classes: iconClass, [span(classes: 'i $icon', [])]),
      div(classes: 'feature-id', [
        h3([.text(title)]),
        p([.text(subtitle)]),
      ]),
      div(classes: 'feature-badges', [
        for (final badge in badges) span(classes: badge.$2 ? 'badge live' : 'badge', [.text(badge.$1)]),
      ]),
    ]);
  }

  static Component _metric(String value, String label) {
    return div(classes: 'metric', [
      b([.text(value)]),
      span([.text(label)]),
    ]);
  }

  static Component _featureFoot({required List<String> tags, String? liveUrl}) {
    return div(classes: 'feature-foot', [
      div(classes: 'tag-row', [
        for (final tag in tags) span(classes: 'tag', [.text(tag)]),
      ]),
      div(classes: 'store-row', [
        if (liveUrl != null)
          a(
            href: liveUrl,
            classes: 'store store--live',
            attributes: const {'target': '_blank', 'rel': 'noopener'},
            [
              span(classes: 'i i-external', []),
              .text('Live site'),
            ],
          ),
        a(
          href: _github,
          classes: 'store',
          attributes: const {'target': '_blank', 'rel': 'noopener'},
          [
            span(classes: 'i i-code', []),
            .text('GitHub'),
          ],
        ),
      ]),
    ]);
  }

  static Component _compactCard(_CompactProject project) {
    final content = [
      div(classes: 'compact-top', [
        span(classes: 'compact-icon', [span(classes: 'i ${project.icon}', [])]),
        h4([.text(project.title)]),
        if (project.href != null) span(classes: 'compact-arrow i i-arrow', []),
      ]),
      p([.text(project.description)]),
      div(classes: 'tag-row', [
        for (final tag in project.tags) span(classes: 'tag', [.text(tag)]),
      ]),
    ];

    if (project.href == null) return div(classes: 'compact', content);
    return a(
      href: project.href!,
      classes: 'compact',
      attributes: const {'target': '_blank', 'rel': 'noopener'},
      content,
    );
  }

  static const _compactProjects = [
    _CompactProject(
      icon: 'i-users',
      title: 'Chess Night',
      description:
          'A real-time multiplayer chess game in Godot — board logic, turn validation and synchronised game state over the network.',
      tags: ['Godot', 'GDScript', 'State sync'],
      href: _github,
    ),
    _CompactProject(
      icon: 'i-code',
      title: 'Portfolio Website',
      description:
          'This site — a fully static Jaspr/Dart build with a CSS theme switch, responsive layout and almost no client JavaScript.',
      tags: ['Jaspr', 'Dart', 'Static site'],
      href: _github,
    ),
    _CompactProject(
      icon: 'i-terminal',
      title: 'Linux & Bash Automation',
      description:
          'Shell scripts for log parsing, backups and environment bootstrapping, used to automate day-to-day development and system tasks.',
      tags: ['Linux', 'Bash', 'Automation'],
    ),
    _CompactProject(
      icon: 'i-spark',
      title: 'LeetCode & HackerRank',
      description:
          'Practising data structures and algorithms in Java and Python — 100+ problems across arrays, graphs and dynamic programming.',
      tags: ['DSA', 'Java', 'Python'],
    ),
  ];
}

class _CompactProject {
  const _CompactProject({
    required this.icon,
    required this.title,
    required this.description,
    required this.tags,
    this.href,
  });

  final String icon;
  final String title;
  final String description;
  final List<String> tags;
  final String? href;
}
