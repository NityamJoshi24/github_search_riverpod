class SearchValidator {
  static String? validate(String query) {
    if(query.isEmpty) {
      return 'Search cannot be empty';
    }

    if(query.length < 3) {
      return 'Minimum 3 characters required';
    }

    final regex = RegExp(r'^[a-zA-Z0-9-]+$');
    if(!regex.hasMatch(query)) {
      return 'Only letters, numbers and hyphes allowed';
    }

    return null;
  }
}