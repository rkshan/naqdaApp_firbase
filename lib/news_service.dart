import 'package:html/parser.dart' as html_parser;
import 'package:http/http.dart' as http;

const _newsPageUri = 'https://ornamentalfish.lk/news.php';

class NewsServiceException implements Exception {
  const NewsServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}

class NaqdaNewsArticle {
  const NaqdaNewsArticle({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.publishedAt,
    required this.imageUrl,
  });

  final String id;
  final String title;
  final String excerpt;
  final String publishedAt;
  final Uri? imageUrl;
}

class NaqdaNewsAttachment {
  const NaqdaNewsAttachment({required this.name, required this.url});

  final String name;
  final Uri url;
}

class NaqdaNewsDetails {
  const NaqdaNewsDetails({
    required this.title,
    required this.publishedAt,
    required this.body,
    required this.imageUrl,
    required this.attachments,
  });

  final String title;
  final String publishedAt;
  final String body;
  final Uri? imageUrl;
  final List<NaqdaNewsAttachment> attachments;
}

class NewsService {
  const NewsService({this.client});

  final http.Client? client;

  static final http.Client _defaultClient = http.Client();

  http.Client get _httpClient => client ?? _defaultClient;

  Future<List<NaqdaNewsArticle>> fetchNews() async {
    final uri = Uri.parse(_newsPageUri);
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw NewsServiceException(
        'The news service returned HTTP ${response.statusCode} (${uri.host}).',
      );
    }

    final document = html_parser.parse(response.body);
    final itemsContainer = document.querySelector('#items-container');
    if (itemsContainer == null) {
      throw const FormatException(
        'The news page structure was not recognized.',
      );
    }

    return itemsContainer
        .querySelectorAll('.news-item')
        .map((item) {
          final title = item.querySelector('.news-title')?.text.trim();
          final detailButton = item.querySelector('.btn-detail');
          final id = detailButton?.attributes['data-id'];
          if (title == null || title.isEmpty || id == null || id.isEmpty) {
            throw const FormatException(
              'A news item is missing its title or ID.',
            );
          }

          final imagePath = item
              .querySelector('.news-item-image img')
              ?.attributes['src'];
          final publishedAt = item
              .querySelector('.news-meta span')
              ?.text
              .replaceAll(RegExp(r'\s+'), ' ')
              .trim();

          return NaqdaNewsArticle(
            id: id,
            title: title,
            excerpt:
                item
                    .querySelector('.news-excerpt')
                    ?.text
                    .replaceAll(RegExp(r'\s+'), ' ')
                    .trim() ??
                '',
            publishedAt: publishedAt ?? '',
            imageUrl: imagePath == null ? null : uri.resolve(imagePath),
          );
        })
        .toList(growable: false);
  }

  Future<NaqdaNewsDetails> fetchDetails(String id) async {
    final uri = Uri.parse(
      _newsPageUri,
    ).resolve('get_detail.php').replace(queryParameters: {'id': id});
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw NewsServiceException(
        'The news service returned HTTP ${response.statusCode} (${uri.host}).',
      );
    }

    final document = html_parser.parse(response.body);
    final title = document.querySelector('h2')?.text.trim();
    if (title == null || title.isEmpty) {
      throw const FormatException('The news article could not be read.');
    }

    final imagePath = document.querySelector('img')?.attributes['src'];
    final body = document.body?.children
        .where(
          (element) =>
              element.localName == 'div' &&
              element.querySelector('a') == null &&
              element.querySelector('img') == null,
        )
        .map((element) => element.text.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((text) => text.isNotEmpty)
        .join('\n\n');

    return NaqdaNewsDetails(
      title: title,
      publishedAt: document.querySelector('p')?.text.trim() ?? '',
      body: body ?? '',
      imageUrl: imagePath == null ? null : uri.resolve(imagePath),
      attachments: document
          .querySelectorAll('a[href]')
          .map((link) {
            final href = link.attributes['href']!;
            return NaqdaNewsAttachment(
              name: link.text.trim(),
              url: uri.resolve(href),
            );
          })
          .toList(growable: false),
    );
  }
}
