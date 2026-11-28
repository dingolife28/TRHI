import 'blog_data.dart';

/// Die drei neuesten Artikel des statischen Blogs unter /blog/.
///
/// Der Blog besteht aus echten HTML-Seiten (fuer Google lesbar), nicht aus
/// Flutter-Screens. Fuer die Vorschau auf der Startseite werden hier nur die
/// Anzeige-Daten gespiegelt; der zweite Eintrag im Record ist der Dateiname
/// unter /blog/. Die Artikel sind deutschsprachig, DE- und EN-Felder sind
/// deshalb identisch.
///
/// Generiert aus web/blog/index.html — bei neuen Artikeln neu erzeugen.
final List<(BlogPost, String)> featuredStaticArticles = [
  (
    BlogPost(
      slug: '2026-11-22_bewegung-immunsystem-erkaeltung-winter',
      categoryKey: 'static',
      tag: 'Immunsystem · November 2026', tagEn: 'Immunsystem · November 2026',
      title: 'Sport im Erkältungswinter: Wie Bewegung dein Immunsystem trainiert', titleEn: 'Sport im Erkältungswinter: Wie Bewegung dein Immunsystem trainiert',
      teaser: 'BJSM-Studie mit 1.002 Erwachsenen: Wer an fünf Tagen pro Woche aktiv war, hatte 43 % weniger Krankheitstage. Dazu: der Mythos vom „offenen Fenster“, Schlaf als Schutzfaktor, die Nacken-Regel und Quiz.', teaserEn: 'BJSM-Studie mit 1.002 Erwachsenen: Wer an fünf Tagen pro Woche aktiv war, hatte 43 % weniger Krankheitstage. Dazu: der Mythos vom „offenen Fenster“, Schlaf als Schutzfaktor, die Nacken-Regel und Quiz.',
      content: '', contentEn: '',
      readingTimeMin: 6,
      publishedAt: DateTime(2026, 11, 22),
    ),
    '2026-11-22_bewegung-immunsystem-erkaeltung-winter.html',
  ),
  (
    BlogPost(
      slug: '2026-11-15_ultra-verarbeitete-lebensmittel-gesundheit',
      categoryKey: 'static',
      tag: 'Ernährung · November 2026', tagEn: 'Ernährung · November 2026',
      title: 'Ultra-verarbeitete Lebensmittel: Was 10 Millionen Datensätze über Fertigprodukte verraten', titleEn: 'Ultra-verarbeitete Lebensmittel: Was 10 Millionen Datensätze über Fertigprodukte verraten',
      teaser: 'BMJ-Review mit fast 10 Millionen Teilnehmenden, Lancet-Serie 2025 und zwei kontrollierte Studien: Mit Fertigkost aßen Menschen rund 500 kcal pro Tag mehr. Dazu: NOVA-Faustregel, Tausch-Tabelle und Quiz.', teaserEn: 'BMJ-Review mit fast 10 Millionen Teilnehmenden, Lancet-Serie 2025 und zwei kontrollierte Studien: Mit Fertigkost aßen Menschen rund 500 kcal pro Tag mehr. Dazu: NOVA-Faustregel, Tausch-Tabelle und Quiz.',
      content: '', contentEn: '',
      readingTimeMin: 6,
      publishedAt: DateTime(2026, 11, 15),
    ),
    '2026-11-15_ultra-verarbeitete-lebensmittel-gesundheit.html',
  ),
  (
    BlogPost(
      slug: '2026-11-02_kaffee-tee-lebenserwartung-tassen',
      categoryKey: 'static',
      tag: 'Ernährung · November 2026', tagEn: 'Ernährung · November 2026',
      title: 'Kaffee und Tee: Wie viele Tassen passen zur Lebenserwartung?', titleEn: 'Kaffee und Tee: Wie viele Tassen passen zur Lebenserwartung?',
      teaser: 'Meta-Analyse mit 1,6 Millionen Menschen und UK-Biobank-Daten mit 498.158 Teilnehmenden: Bis etwa vier Tassen Kaffee täglich gingen mit rund 14 % geringerer Sterblichkeit einher. Dazu: Wann Vorsicht gilt, Praxistipps und Quiz.', teaserEn: 'Meta-Analyse mit 1,6 Millionen Menschen und UK-Biobank-Daten mit 498.158 Teilnehmenden: Bis etwa vier Tassen Kaffee täglich gingen mit rund 14 % geringerer Sterblichkeit einher. Dazu: Wann Vorsicht gilt, Praxistipps und Quiz.',
      content: '', contentEn: '',
      readingTimeMin: 6,
      publishedAt: DateTime(2026, 11, 2),
    ),
    '2026-11-02_kaffee-tee-lebenserwartung-tassen.html',
  ),
];
