import 'package:flutter/widgets.dart';

class TagProvider {
  final String tagName;
  final Color tagColor;
  // final String tastingList;

  TagProvider({
    required this.tagName,
    required this.tagColor,
  });
}

class TagDetailsProvider with ChangeNotifier {
  final List<TagProvider> _tagDetails = [];
  List<TagProvider> get tagDetails => _tagDetails;
  void addTagDetails(
    String name,
    Color color,
  ) {
    _tagDetails.add(TagProvider(
      tagName: name,
      tagColor: color,
    ));
    notifyListeners();
  }

  void removeTagAt(int index) {
    _tagDetails.removeAt(index);
    notifyListeners();
  }
}
