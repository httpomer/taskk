import 'package:flutter/material.dart';

class HashtagUtils {
  static List<String> extractHashtags(String text) {
    final RegExp hashtagRegex = RegExp(r'#\w+');
    final matches = hashtagRegex.allMatches(text);
    return matches.map((match) => match.group(0)!).toList();
  }

  static Set<String> mergeHashtags(List<String> autoHashtags, String manualText) {
    final Set<String> allHashtags = Set.from(autoHashtags);

    final manualHashtags = extractHashtags(manualText);
    allHashtags.addAll(manualHashtags);
    
    return allHashtags;
  }

  static List<TextSpan> buildHashtagSpans(
    String text, {
    Color hashtagColor = Colors.blue,
    TextStyle? baseStyle,
  }) {
    final List<TextSpan> spans = [];
    final RegExp hashtagRegex = RegExp(r'#\w+');
    int lastMatchEnd = 0;

    for (final match in hashtagRegex.allMatches(text)) {
      if (match.start > lastMatchEnd) {
        spans.add(TextSpan(
          text: text.substring(lastMatchEnd, match.start),
          style: baseStyle,
        ));
      }
      spans.add(TextSpan(
        text: match.group(0),
        style: baseStyle?.copyWith(
          color: hashtagColor,
          fontWeight: FontWeight.bold,
        ) ?? TextStyle(
          color: hashtagColor,
          fontWeight: FontWeight.bold,
        ),
      ));

      lastMatchEnd = match.end;
    }
    if (lastMatchEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastMatchEnd),
        style: baseStyle,
      ));
    }

    return spans;
  }
}
