import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'matrix_rain.dart';

class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  static const _chips = [
    'TypeScript',
    'React',
    'Node.js',
    'Express',
    'MongoDB',
    'Flutter',
  ];
  static const _github = 'https://github.com/Lakshanediri';
  static const _campusLive = 'https://campus-matrix-project-2-0-kjm2.vercel.app';

  @override
  Component build(BuildContext context) {
    return section(id: 'about', classes: 'hero', [
      const MatrixRain(extraClass: 'matrix--hero'),
      div(
        classes: 'hero-bg',
        attributes: {'aria-hidden': 'true'},
        [
          span(classes: 'glow glow-a', []),
          span(classes: 'glow glow-b', []),
          span(classes: 'grid', []),
        ],
      ),
      div(classes: 'wrap hero-grid', [
        div(classes: 'hero-copy', [
          div(classes: 'hero-kicker', [
            span(classes: 'status', [
              span(classes: 'pulse', []),
              .text('Open to SE roles & internships'),
            ]),
            span(classes: 'mono', [.text('Full-Stack · Mobile · Backend')]),
          ]),
          h1([
            span(classes: 'line', [.text('Full-Stack')]),
            span(classes: 'line grad', [.text('Software')]),
            span(classes: 'line', [
              .text('Engineer'),
              span(classes: 'dot', [.text('.')]),
            ]),
          ]),
          p(classes: 'hero-lead', [
            .text(
              'Software engineering undergraduate focused on building scalable ',
            ),
            strong([.text('full-stack web and mobile applications')]),
            .text(
              '. Experienced in TypeScript, React, Node.js, Express, MongoDB and '
              'Python, alongside relational databases, native Android and '
              'Flutter development.',
            ),
          ]),
          div(classes: 'hero-stats', [
            _stat(value: '04', unit: '', label: 'Projects built'),
            _stat(value: '100', unit: '+', label: 'DSA problems'),
            _stat(value: '2028', unit: '', label: 'BSc SE expected'),
          ]),
          div(classes: 'hero-actions', [
            a(href: '#projects', classes: 'btn btn-primary', [
              .text('View projects'),
              span(classes: 'i i-arrow', []),
            ]),
            a(
              href: 'cv.pdf',
              classes: 'btn btn-ghost',
              attributes: {'download': ''},
              [
                .text('Download CV'),
                span(classes: 'i i-down', []),
              ],
            ),
            a(href: '#contact', classes: 'btn btn-quiet', [
              .text('Contact'),
              span(classes: 'i i-arrow', []),
            ]),
          ]),
          div(classes: 'hero-stack', [
            span(classes: 'label', [.text('Stack')]),
            for (final chip in _chips) span(classes: 'chip', [.text(chip)]),
          ]),
        ]),
        _buildVisual(),
      ]),
    ]);
  }

  static Component _stat({
    required String value,
    required String unit,
    required String label,
  }) {
    return div(classes: 'stat', [
      span(classes: 'stat-num', [
        .text(value),
        em([.text(unit)]),
      ]),
      span(classes: 'stat-label', [.text(label)]),
    ]);
  }

  static Component _buildVisual() {
    return div(classes: 'hero-visual', [
      span(classes: 'visual-ring', attributes: {'aria-hidden': 'true'}, const []),
      div(classes: 'phone', [
        div(classes: 'phone-screen', [
          div(classes: 'phone-statusbar', [
            span([.text('9:41')]),
            span(classes: 'island', []),
            span(classes: 'bars', [
              for (var i = 0; i < 4; i++) span([]),
            ]),
          ]),
          div(classes: 'app-viewport', [
            _buildHome(),
            _buildDetail(
              id: 'campus',
              icon: 'i-layers',
              eyebrow: 'MERN · TypeScript · Full-stack',
              title: 'CampusMatrix 2.0',
              summary:
                  'A full-stack campus platform: a React + TypeScript client, an '
                  'Express REST API and MongoDB data models, with AI study tools, '
                  'deadlines and role-based dashboards, live on Vercel.',
              points: const [
                'JWT authentication with role-based access for students, staff and admins',
                'REST API and MongoDB schemas for courses, resources and file uploads',
                'AI study assistant, task board and analytics dashboard',
              ],
              stack: const ['React', 'TypeScript', 'Node.js', 'Express', 'MongoDB'],
              arch: const ['React UI', 'REST API', 'MongoDB'],
              link: _campusLive,
              linkLabel: 'Open live site',
            ),
            _buildDetail(
              id: 'pitch',
              icon: 'i-chart',
              eyebrow: 'Flutter · Supabase Postgres · Building',
              title: 'Pitch Finder',
              summary:
                  'A cross-platform app for finding pitches nearby, powered by a '
                  'Supabase Postgres schema with geospatial indexing and offline '
                  'caching.',
              points: const [
                'Normalised Postgres schema with row-level security for listings',
                'H3 grid indexing to query nearby pitches efficiently',
                'Offline-friendly caching and real-time updates in Flutter',
              ],
              stack: const ['Flutter', 'Dart', 'Supabase', 'PostgreSQL', 'H3'],
              arch: const ['Flutter app', 'Supabase API', 'Postgres'],
              link: _github,
            ),
            _buildDetail(
              id: 'procut',
              icon: 'i-clock',
              eyebrow: 'Native Android · Java · Sensors',
              title: 'ProCutNation',
              summary:
                  'A native Android productivity app that turns deep work into a '
                  'game — Pomodoro timers, hardware sensor integration and quiet '
                  'study spots nearby.',
              points: const [
                'Light-sensor and lifecycle-aware listeners that pause focus sessions',
                'Background state management for timers, notifications and streaks',
                'Google Maps API integration for nearby study spots',
              ],
              stack: const ['Java', 'Android SDK', 'Sensors', 'Google Maps'],
              arch: const ['Android UI', 'Services', 'Local store'],
              link: _github,
            ),
          ]),
          span(classes: 'phone-homebar', attributes: {'aria-hidden': 'true'}, const []),
        ]),
      ]),
      div(classes: 'float-card float-edu', [
        span(classes: 'fc-label', [
          span(classes: 'i i-layers', []),
          .text('Education'),
        ]),
        span(classes: 'fc-value', [
          .text('BSc SE '),
          small([.text('@ OUSL')]),
        ]),
        span(classes: 'row', [
          span(classes: 'i i-check', []),
          .text('Software Engineering'),
        ]),
        span(classes: 'row', [
          span(classes: 'i i-check', []),
          .text('2022 — 2028'),
        ]),
      ]),
      div(classes: 'float-card float-live', [
        span(classes: 'fc-label', [
          span(classes: 'i i-bolt', []),
          .text('Now building'),
        ]),
        span(classes: 'row', [
          span(classes: 'i i-check', []),
          .text('CampusMatrix 2.0 · MERN'),
        ]),
        span(classes: 'row', [
          span(classes: 'i i-check', []),
          .text('React + Express API'),
        ]),
      ]),
      div(classes: 'float-card float-metric', [
        span(classes: 'fc-label', [.text('CampusMatrix')]),
        span(classes: 'fc-value', [
          .text('12 '),
          small([.text('REST APIS')]),
        ]),
        span(
          classes: 'bars',
          attributes: {'aria-hidden': 'true'},
          [
            for (var i = 0; i < 6; i++) span([]),
          ],
        ),
      ]),
    ]);
  }

  // ---------------------------------------------------------------- app UI

  static Component _buildHome() {
    return div(classes: 'app-home', [
      div(classes: 'home-head', [
        img(
          src: 'images/profile.jpg',
          alt: 'Lakshan Edirisinghe, software engineer',
          classes: 'home-photo',
        ),
        span(classes: 'home-shade', attributes: {'aria-hidden': 'true'}, const []),
        div(classes: 'home-head-copy', [
          span(classes: 'home-status', [
            span(classes: 'pulse', []),
            .text('Open to SE roles'),
          ]),
          strong([.text('Lakshan Edirisinghe')]),
          span(classes: 'home-role', [.text('Software Engineer')]),
        ]),
      ]),
      div(classes: 'home-body', [
        div(classes: 'home-stats', [
          _appStat('04', 'Projects'),
          _appStat('100+', 'DSA'),
          _appStat('2028', 'BSc SE'),
        ]),
        div(classes: 'home-block', [
          div(classes: 'home-label', [
            span([.text('Projects')]),
            span(classes: 'home-label-hint', [.text('Tap to open')]),
          ]),
          _projectRow('campus', 'CampusMatrix 2.0', 'MERN · TypeScript', 'i-layers'),
          _projectRow('pitch', 'Pitch Finder', 'Flutter · Supabase', 'i-chart'),
          _projectRow('procut', 'ProCutNation', 'Android · Java', 'i-clock'),
        ]),
        div(classes: 'home-block', [
          div(classes: 'home-label', [
            span([.text('Now building')]),
          ]),
          div(classes: 'home-card', [
            span(classes: 'home-card-icon', [span(classes: 'i i-bolt', [])]),
            div(classes: 'home-card-copy', [
              strong([.text('CampusMatrix 2.0')]),
              span([
                .text(
                  'Full-stack campus platform — React client, Express API '
                  'and MongoDB.',
                ),
              ]),
            ]),
          ]),
        ]),
        div(classes: 'home-block', [
          div(classes: 'home-label', [
            span([.text('Stack')]),
          ]),
          div(classes: 'home-chips', [
            for (final chip in const ['React', 'Node.js', 'Express', 'MongoDB', 'TypeScript'])
              span(classes: 'home-chip', [.text(chip)]),
          ]),
        ]),
        div(classes: 'home-block', [
          div(classes: 'home-label', [
            span([.text('Education')]),
          ]),
          div(classes: 'home-card', [
            span(classes: 'home-card-icon', [span(classes: 'i i-layers', [])]),
            div(classes: 'home-card-copy', [
              strong([.text('BSc Software Engineering')]),
              span([.text('Open University of Sri Lanka · 2022 — 2028')]),
            ]),
          ]),
        ]),
        div(classes: 'home-actions', [
          a(
            href: _github,
            classes: 'home-btn',
            attributes: const {'target': '_blank', 'rel': 'noopener'},
            [span(classes: 'i i-code', []), .text('GitHub')],
          ),
          a(href: '#contact', classes: 'home-btn home-btn-ghost', [
            span(classes: 'i i-mail', []),
            .text('Message'),
          ]),
        ]),
        div(classes: 'home-note', [.text('Scroll inside · tap a project')]),
      ]),
    ]);
  }

  static Component _appStat(String value, String label) {
    return div(classes: 'home-stat', [
      b([.text(value)]),
      span([.text(label)]),
    ]);
  }

  static Component _projectRow(String id, String name, String meta, String icon) {
    return button(
      type: ButtonType.button,
      classes: 'app-project',
      attributes: {'data-project': id, 'aria-label': 'Open $name'},
      [
        span(classes: 'ap-art ap-art--$id', [
          span(classes: 'i $icon', []),
        ]),
        span(classes: 'ap-info', [
          strong([.text(name)]),
          span([.text(meta)]),
        ]),
        span(
          classes: 'ap-go',
          attributes: {'aria-hidden': 'true'},
          [
            span(classes: 'i i-arrow', []),
          ],
        ),
      ],
    );
  }

  static Component _buildDetail({
    required String id,
    required String icon,
    required String eyebrow,
    required String title,
    required String summary,
    required List<String> points,
    required List<String> stack,
    required List<String> arch,
    required String link,
    String linkLabel = 'View on GitHub',
  }) {
    return div(
      classes: 'app-detail',
      attributes: {'data-project': id, 'aria-hidden': 'true', 'tabindex': '-1'},
      [
        div(classes: 'detail-scroll', [
          div(classes: 'detail-banner ap-art ap-art--$id', [
            span(classes: 'i $icon', []),
          ]),
          div(classes: 'detail-body', [
            span(classes: 'detail-eyebrow', [.text(eyebrow)]),
            h3([.text(title)]),
            p(classes: 'detail-summary', [.text(summary)]),
            div(classes: 'detail-points', [
              for (final point in points)
                span(classes: 'detail-point', [
                  span(classes: 'i i-check', []),
                  .text(point),
                ]),
            ]),
            div(classes: 'detail-label', [.text('Stack')]),
            div(classes: 'detail-chips', [
              for (final item in stack) span(classes: 'detail-chip', [.text(item)]),
            ]),
            div(classes: 'detail-label', [.text('Architecture')]),
            div(classes: 'detail-arch', [
              for (var i = 0; i < arch.length; i++) ...[
                if (i > 0) span(classes: 'arch-arrow', [.text('→')]),
                span(classes: 'arch-node', [.text(arch[i])]),
              ],
            ]),
            a(
              href: link,
              classes: 'detail-link',
              attributes: const {'target': '_blank', 'rel': 'noopener'},
              [.text(linkLabel), span(classes: 'i i-external', [])],
            ),
          ]),
        ]),
        button(
          type: ButtonType.button,
          classes: 'detail-back',
          attributes: {'aria-label': 'Back to profile'},
          [span(classes: 'i i-up', [])],
        ),
      ],
    );
  }
}
