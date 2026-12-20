import 'package:flutter/material.dart';
import 'package:naqda/news_service.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key, this.service = const NewsService()});

  final NewsService service;

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  late Future<List<NaqdaNewsArticle>> _news;

  @override
  void initState() {
    super.initState();
    _news = widget.service.fetchNews();
  }

  void _refresh() {
    setState(() {
      _news = widget.service.fetchNews();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F9),
        foregroundColor: const Color(0xFF0C3D56),
        elevation: 0,
        title: const Text(
          'NAQDA News',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh news',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: FutureBuilder<List<NaqdaNewsArticle>>(
              future: _news,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return _NewsMessage(
                    message: 'Unable to load news: ${snapshot.error}',
                    actionLabel: 'Try again',
                    onPressed: _refresh,
                    secondaryActionLabel: 'Open NAQDA news website',
                    onSecondaryPressed: () => _openNewsWebsite(context),
                  );
                }

                final articles = snapshot.data!;
                if (articles.isEmpty) {
                  return const _NewsMessage(
                    message: 'There are no news articles available right now.',
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    _refresh();
                    await _news;
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                    itemCount: articles.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) => _NewsCard(
                      article: articles[index],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => _NewsDetailPage(
                            article: articles[index],
                            service: widget.service,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openNewsWebsite(BuildContext context) async {
    final opened = await launchUrl(
      Uri.parse('https://ornamentalfish.lk/news.php'),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open the news website.')),
      );
    }
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.article, required this.onTap});

  final NaqdaNewsArticle article;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFDCE8ED)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (article.imageUrl != null)
              Image.network(
                article.imageUrl.toString(),
                height: 190,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const _NewsImageFallback(),
              )
            else
              const _NewsImageFallback(),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (article.publishedAt.isNotEmpty) ...[
                    Text(
                      article.publishedAt,
                      style: const TextStyle(
                        color: Color(0xFF0B6D93),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Text(
                    article.title,
                    style: const TextStyle(
                      color: Color(0xFF0C3D56),
                      fontSize: 18,
                      height: 1.3,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (article.excerpt.isNotEmpty) ...[
                    const SizedBox(height: 9),
                    Text(
                      article.excerpt,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF5D7381),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Text(
                        'Read article',
                        style: TextStyle(
                          color: Color(0xFF0B6D93),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(width: 6),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Color(0xFF0B6D93),
                        size: 18,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NewsImageFallback extends StatelessWidget {
  const _NewsImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      color: const Color(0xFFE6F5FA),
      child: const Icon(
        Icons.newspaper_outlined,
        color: Color(0xFF0B6D93),
        size: 42,
      ),
    );
  }
}

class _NewsMessage extends StatelessWidget {
  const _NewsMessage({
    required this.message,
    this.actionLabel,
    this.onPressed,
    this.secondaryActionLabel,
    this.onSecondaryPressed,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onPressed;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.newspaper_outlined,
              color: Color(0xFF0B6D93),
              size: 42,
            ),
            const SizedBox(height: 14),
            Text(message, textAlign: TextAlign.center),
            if (actionLabel != null) ...[
              const SizedBox(height: 12),
              FilledButton(onPressed: onPressed, child: Text(actionLabel!)),
            ],
            if (secondaryActionLabel != null) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: onSecondaryPressed,
                child: Text(secondaryActionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NewsDetailPage extends StatefulWidget {
  const _NewsDetailPage({required this.article, required this.service});

  final NaqdaNewsArticle article;
  final NewsService service;

  @override
  State<_NewsDetailPage> createState() => _NewsDetailPageState();
}

class _NewsDetailPageState extends State<_NewsDetailPage> {
  late Future<NaqdaNewsDetails> _details;

  @override
  void initState() {
    super.initState();
    _details = widget.service.fetchDetails(widget.article.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F9),
        foregroundColor: const Color(0xFF0C3D56),
        elevation: 0,
        title: const Text('News article'),
      ),
      body: FutureBuilder<NaqdaNewsDetails>(
        future: _details,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _NewsMessage(
              message: 'Unable to load this article: ${snapshot.error}',
              actionLabel: 'Try again',
              onPressed: () => setState(
                () => _details = widget.service.fetchDetails(widget.article.id),
              ),
            );
          }

          final details = snapshot.data!;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  if (details.imageUrl != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.network(
                        details.imageUrl.toString(),
                        height: 220,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const _NewsImageFallback(),
                      ),
                    ),
                  const SizedBox(height: 20),
                  Text(
                    details.title,
                    style: const TextStyle(
                      color: Color(0xFF0C3D56),
                      fontSize: 25,
                      height: 1.2,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (details.publishedAt.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      details.publishedAt,
                      style: const TextStyle(
                        color: Color(0xFF0B6D93),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  if (details.body.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Text(
                      details.body,
                      style: const TextStyle(
                        color: Color(0xFF405E6B),
                        fontSize: 16,
                        height: 1.65,
                      ),
                    ),
                  ],
                  if (details.attachments.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'Attachments',
                      style: TextStyle(
                        color: Color(0xFF0C3D56),
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (final attachment in details.attachments)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.attach_file,
                          color: Color(0xFF0B6D93),
                        ),
                        title: Text(attachment.name),
                        onTap: () => _openAttachment(context, attachment),
                      ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openAttachment(
    BuildContext context,
    NaqdaNewsAttachment attachment,
  ) async {
    final opened = await launchUrl(
      attachment.url,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open this attachment.')),
      );
    }
  }
}
