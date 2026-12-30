import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/vocabulary_data.dart';
import '../../models/vocabulary_model.dart';
import '../../providers/app_providers.dart';

class DictionaryScreen extends ConsumerStatefulWidget {
  const DictionaryScreen({super.key});

  @override
  ConsumerState<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends ConsumerState<DictionaryScreen> {
  String _query = '';
  bool _favoritesOnly = false;

  @override
  Widget build(BuildContext context) {
    final favorites = ref.watch(favoritesProvider);
    final words = VocabularyData.allWords.where((w) {
      final matchesQuery = w.word.toLowerCase().contains(_query.toLowerCase()) ||
          w.meaning.toLowerCase().contains(_query.toLowerCase());
      final matchesFav = !_favoritesOnly || favorites.contains(w.id);
      return matchesQuery && matchesFav;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Offline Dictionary (300 Words)'),
        actions: [
          IconButton(
            icon: Icon(
              _favoritesOnly ? Icons.bookmark : Icons.bookmark_border,
            ),
            tooltip: 'Show Bookmarks',
            onPressed: () => setState(() => _favoritesOnly = !_favoritesOnly),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search English words or meanings...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (val) => setState(() => _query = val),
            ),
          ),
          Expanded(
            child: words.isEmpty
                ? const Center(child: Text('No matching words found.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: words.length,
                    itemBuilder: (context, index) {
                      final word = words[index];
                      final isFav = favorites.contains(word.id);
                      return _WordTile(word: word, isFav: isFav);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _WordTile extends ConsumerWidget {
  final VocabularyWord word;
  final bool isFav;

  const _WordTile({required this.word, required this.isFav});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        title: Row(
          children: [
            Text(word.word, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
            Chip(
              label: Text(word.partOfSpeech, style: const TextStyle(fontSize: 11)),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        subtitle: Text(word.meaning, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.volume_up_rounded),
              onPressed: () => ref.read(ttsServiceProvider).speak(word.word),
            ),
            IconButton(
              icon: Icon(
                isFav ? Icons.bookmark : Icons.bookmark_border,
                color: isFav ? Theme.of(context).colorScheme.primary : null,
              ),
              onPressed: () =>
                  ref.read(favoritesProvider.notifier).toggle(word.id),
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Meaning: ${word.meaning}'),
                const SizedBox(height: 6),
                Text('Tamil: ${word.tamilMeaning}'),
                Text('Hindi: ${word.hindiMeaning}'),
                const SizedBox(height: 6),
                Text('Synonyms: ${word.synonyms.join(', ')}'),
                Text('Antonyms: ${word.antonyms.join(', ')}'),
                const SizedBox(height: 6),
                Text(
                  'Example: "${word.exampleSentence}"',
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
