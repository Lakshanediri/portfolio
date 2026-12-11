import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ExperienceSection extends StatelessComponent {
  const ExperienceSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'experience', classes: 'section experience', [
      div(classes: 'wrap', [
        div(classes: 'section-head', [
          div([
            p(classes: 'eyebrow', [.text('Education & hands-on work')]),
            h2([
              .text('Education & '),
              em([.text('project')]),
              .text(' experience'),
            ]),
          ]),
          span(classes: 'xp-meta-badge', [
            span(classes: 'i i-layers', []),
            .text('OUSL · 2022 — 2028'),
          ]),
        ]),
        div(classes: 'timeline', [
          _entry(
            period: '2024 — Present',
            role: 'Full-Stack & Mobile Developer',
            company: 'Independent projects & coursework',
            place: 'Sri Lanka — remote',
            bullets: [
              [
                .text('Designed and built '),
                strong([.text('CampusMatrix 2.0')]),
                .text(
                  ', a MERN-stack campus platform with a React + TypeScript '
                  'client, an Express REST API, MongoDB schemas, JWT role-based '
                  'auth and file uploads.',
                ),
              ],
              [
                .text('Implemented '),
                strong([.text('real-time state synchronization')]),
                .text(
                  ' and offline-friendly caching in Pitch Finder, backed by a '
                  'Supabase Postgres schema with H3 geospatial indexing.',
                ),
              ],
              [
                .text('Shipped '),
                strong([.text('ProCutNation')]),
                .text(
                  ', a native Android app in Java that integrates hardware light '
                  'sensors, background services and the Google Maps API.',
                ),
              ],
              [
                .text(
                  'Automated repetitive development and system tasks with ',
                ),
                strong([.text('Linux/Bash scripts')]),
                .text(', and documented APIs and data models for each project.'),
              ],
            ],
            tags: const [
              'React',
              'TypeScript',
              'Node.js',
              'Express',
              'MongoDB',
              'Flutter',
            ],
          ),
          _entry(
            period: '2022 — 2028 (expected)',
            role: 'BSc Software Engineering',
            company: 'Open University of Sri Lanka',
            place: 'Sri Lanka · Undergraduate',
            bullets: [
              [
                .text(
                  'Coursework across data structures and algorithms, '
                  'object-oriented programming, relational and NoSQL databases, '
                  'operating systems and software engineering practice.',
                ),
              ],
              [
                .text('Solved '),
                strong([.text('100+ DSA problems')]),
                .text(
                  ' on LeetCode and HackerRank in Java and Python, with a focus '
                  'on complexity analysis and algorithmic problem solving.',
                ),
              ],
              [
                .text(
                  'Strong Git/GitHub workflows and Linux fundamentals, with '
                  'collaborative and open-source project experience.',
                ),
              ],
            ],
            tags: const ['DSA', 'OOP', 'MongoDB', 'PostgreSQL', 'Git', 'Linux'],
          ),
        ]),
        div(classes: 'kpi-strip', [
          _kpi('04', '', 'Projects built'),
          _kpi('100', '+', 'DSA problems'),
          _kpi('12', '+', 'REST endpoints'),
          _kpi('2028', '', 'BSc SE expected'),
        ]),
      ]),
    ]);
  }

  static Component _entry({
    required String period,
    required String role,
    required String company,
    required String place,
    required List<List<Component>> bullets,
    required List<String> tags,
  }) {
    return article(classes: 'xp', [
      span(classes: 'xp-dot', attributes: {'aria-hidden': 'true'}, const []),
      div(classes: 'xp-meta', [
        span(classes: 'xp-period', [.text(period)]),
        h3([.text(role)]),
        p(classes: 'xp-company', [.text(company)]),
        span(classes: 'xp-place', [
          span(classes: 'i i-pin', []),
          .text(place),
        ]),
      ]),
      div(classes: 'xp-body', [
        ul([
          for (final bullet in bullets) li(bullet),
        ]),
        div(classes: 'tag-row', [
          for (final tag in tags) span(classes: 'tag', [.text(tag)]),
        ]),
      ]),
    ]);
  }

  static Component _kpi(String value, String unit, String label) {
    return div(classes: 'kpi', [
      b([
        .text(value),
        if (unit.isNotEmpty) em([.text(unit)]),
      ]),
      span([.text(label)]),
    ]);
  }
}
