class SearchBody {
  final String q;
  final String searchIn;
  final int? page;
  final int? pageSize;

  const SearchBody({
    required this.q,
    this.searchIn = 'title',
    this.page = 1,
    this.pageSize = 15,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'q': q,
      'searchIn': searchIn,
      'page': page,
      'pageSize': pageSize,
    };
  }

  factory SearchBody.fromMap(Map<String, dynamic> map) {
    return SearchBody(
      q: map['q'] as String,
      searchIn: map['searchIn'] as String,
      page: map['page'] != null ? map['page'] as int : null,
      pageSize: map['pageSize'] != null ? map['pageSize'] as int : null,
    );
  }
}
