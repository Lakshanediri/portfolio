/// The entrypoint for the **server** environment.
///
/// The [main] method will only be executed on the server during pre-rendering.
/// To run code on the client, check the `main.client.dart` file.
library;

import 'package:jaspr/dom.dart';
// Server-specific Jaspr import.
import 'package:jaspr/server.dart';

// Imports the [App] component.
import 'app.dart';

// This file is generated automatically by Jaspr, do not remove or edit.
import 'main.server.options.dart';

void main() {
  // Initializes the server environment with the generated default options.
  Jaspr.initializeApp(options: defaultServerOptions);

  // Set at build time, e.g. for a project page on GitHub Pages:
  //   jaspr build --dart-define=SITE_BASE=/portfolio/
  const siteBase = String.fromEnvironment('SITE_BASE', defaultValue: '/');

  // Starts the app.
  runApp(
    Document(
      title: 'Lakshan Edirisinghe — Software Engineer',
      lang: 'en',
      base: siteBase,
      viewport: 'width=device-width, initial-scale=1',
      meta: {
        'description':
            'Software engineer building full-stack web and mobile applications with the MERN stack, TypeScript and Python, alongside native Android and Flutter development. Software engineering undergraduate at the Open University of Sri Lanka.',
        'theme-color': '#eef1f7',
      },
      head: [
        link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
        link(
          rel: 'preconnect',
          href: 'https://fonts.gstatic.com',
          attributes: {'crossorigin': ''},
        ),
        link(
          rel: 'stylesheet',
          href:
              'https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;500;600&display=swap',
        ),
        link(rel: 'stylesheet', href: 'styles/main.css'),
        link(rel: 'icon', href: 'images/favicon-le.svg', type: 'image/svg+xml'),
        link(
          rel: 'icon',
          href: 'images/favicon-le.ico',
          type: 'image/x-icon',
          attributes: {'sizes': '16x16 24x24 32x32 48x48 64x64'},
        ),
        link(
          rel: 'apple-touch-icon',
          href: 'images/apple-touch-icon.png',
          attributes: {'sizes': '180x180'},
        ),
        script(src: 'js/phone-app.js', defer: true),
        script(src: 'js/contact-form.js', defer: true),
      ],
      body: const App(),
    ),
  );
}
