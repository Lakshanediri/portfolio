import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  static const _links = [
    (label: 'About', href: '#about'),
    (label: 'Skills', href: '#skills'),
    (label: 'Projects', href: '#projects'),
    (label: 'Experience', href: '#experience'),
    (label: 'Contact', href: '#contact'),
  ];

  @override
  Component build(BuildContext context) {
    return header(classes: 'site-header', [
      div(classes: 'wrap', [
        div(classes: 'nav-shell', [
          a(href: '#top', classes: 'brand', [
            span(classes: 'brand-mark', [.text('LE')]),
            span(classes: 'brand-text', [
              span(classes: 'brand-name', [.text('lakshan.dev')]),
              span(classes: 'brand-role', [.text('Software Engineer')]),
            ]),
          ]),
          nav(
            classes: 'nav-links',
            attributes: {'aria-label': 'Primary'},
            [
              for (final link in _links) a(href: link.href, [.text(link.label)]),
            ],
          ),
          div(classes: 'nav-actions', [
            input(
              type: InputType.checkbox,
              id: 'theme-toggle',
              classes: 'theme-input',
              attributes: {'aria-label': 'Toggle dark mode'},
            ),
            label(htmlFor: 'theme-toggle', classes: 'theme-toggle', [
              span(classes: 'knob', [
                span(classes: 'i i-moon', []),
                span(classes: 'i i-sun', []),
              ]),
            ]),
            a(href: '#contact', classes: 'btn btn-primary nav-cta', [
              .text('Hire me'),
              span(classes: 'i i-arrow', []),
            ]),
          ]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [];
}
