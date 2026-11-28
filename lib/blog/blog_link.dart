import 'package:url_launcher/url_launcher.dart';

/// Der Blog liegt als statisches HTML unter /blog/ — echte, von Google
/// lesbare Seiten, nicht im Flutter-Canvas. Deshalb braucht es einen
/// vollen Seitenwechsel statt go_router: clientseitiges Routing wuerde
/// weiter den alten In-App-Blog zeigen.
const blogIndexPath = '/blog/';

/// Austauschbar, damit Widget-Tests pruefen koennen, wohin verlinkt wird,
/// ohne echte Navigation auszuloesen.
Future<void> Function(String path) openBlogPath = _launchSameTab;

Future<void> _launchSameTab(String path) =>
    launchUrl(Uri.parse(path), webOnlyWindowName: '_self');

/// Blog-Uebersicht oeffnen.
Future<void> openBlogIndex() => openBlogPath(blogIndexPath);

/// Einen einzelnen Artikel oeffnen (Dateiname aus [StaticArticle.file]).
Future<void> openBlogArticle(String file) => openBlogPath('$blogIndexPath$file');
