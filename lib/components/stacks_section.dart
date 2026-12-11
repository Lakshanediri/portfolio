import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class StacksSection extends StatelessComponent {
  const StacksSection({super.key});

  static const _stacks = [
    _Stack(
      icon: 'i-code',
      title: 'Frontend & Web',
      subtitle: 'React & TypeScript',
      rows: [
        ('React & TypeScript', 'UI'),
        ('JavaScript (ES6+)', 'Core'),
        ('Tailwind CSS', 'Styling'),
        ('HTML5 & CSS3', 'Markup'),
        ('Jaspr & Dart', 'Static web'),
      ],
      foot: 'React · TypeScript · Tailwind',
    ),
    _Stack(
      icon: 'i-db',
      title: 'Backend, APIs & Databases',
      subtitle: 'Node, Express & MongoDB',
      rows: [
        ('Node.js & Express', 'REST APIs'),
        ('Python (FastAPI)', 'Services'),
        ('MongoDB & Mongoose', 'NoSQL'),
        ('PostgreSQL & MySQL', 'Relational'),
        ('Supabase', 'Auth + DB'),
      ],
      foot: 'Node · Express · MongoDB · Postgres',
    ),
    _Stack(
      icon: 'i-phone',
      title: 'Mobile Development',
      subtitle: 'Flutter & Android',
      rows: [
        ('Flutter & Dart', 'Cross-platform'),
        ('Android (Java)', 'Native'),
        ('Kotlin', 'Learning'),
        ('Material 3', 'Design'),
        ('Maps & Sensors', 'Device APIs'),
      ],
      foot: 'Flutter · Dart · Kotlin · Android',
    ),
    _Stack(
      icon: 'i-terminal',
      title: 'Systems, DevOps & CS',
      subtitle: 'Linux, Git & fundamentals',
      rows: [
        ('Linux & Bash', 'Daily'),
        ('Git & GitHub', 'Workflow'),
        ('Docker & VMs', 'Containers'),
        ('Data structures & algorithms', 'Practising'),
        ('OOP & design patterns', 'Solid'),
      ],
      foot: 'Linux · Bash · Git · DSA',
    ),
  ];

  @override
  Component build(BuildContext context) {
    return section(id: 'skills', classes: 'section stacks', [
      div(classes: 'wrap', [
        div(classes: 'section-head', [
          div([
            p(classes: 'eyebrow', [.text('Architecture & capabilities')]),
            h2([
              .text('Interactive '),
              em([.text('engineering')]),
              .text(' stacks'),
            ]),
          ]),
          p(classes: 'section-note', [
            .text('MERN · TypeScript · Python'),
            br(),
            .text('Flutter · Android · CS fundamentals'),
          ]),
        ]),
        div(classes: 'stack-grid', [
          for (var i = 0; i < _stacks.length; i++) _stackCard(_stacks[i], i + 1),
        ]),
        div(classes: 'tool-strip', [
          div(classes: 'dots', [
            for (final tool in ['MERN', 'TypeScript', 'Python · FastAPI', 'PostgreSQL · MongoDB', 'Flutter · Android'])
              span([.text(tool)]),
          ]),
          span([.text('Open to Software Engineering roles & internships')]),
        ]),
      ]),
    ]);
  }

  static Component _stackCard(_Stack stack, int index) {
    return article(classes: 'stack-card', [
      div(classes: 'stack-top', [
        span(classes: 'stack-icon', [span(classes: 'i ${stack.icon}', [])]),
        span(classes: 'stack-idx', [.text('STACK / ${index.toString().padLeft(2, '0')}')]),
      ]),
      h3([
        .text(stack.title),
        span([.text(stack.subtitle)]),
      ]),
      ul(classes: 'stack-list', [
        for (final row in stack.rows)
          li([
            .text(row.$1),
            span(classes: 'tag', [.text(row.$2)]),
          ]),
      ]),
      p(classes: 'stack-foot', [.text(stack.foot)]),
    ]);
  }
}

class _Stack {
  const _Stack({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.rows,
    required this.foot,
  });

  final String icon;
  final String title;
  final String subtitle;
  final List<(String, String)> rows;
  final String foot;
}
