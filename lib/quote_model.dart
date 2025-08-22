class QuoteModel {
  int id;
  String quote;
  String author;

  QuoteModel({required this.id, required this.quote, required this.author});

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      id: json['id'], 
      quote: json['quote'], 
      author: json['author']);
  }
}

class QuoteDataModel {
  int total;
  int limit;
  int skip;
  List<QuoteModel> quotes;

  QuoteDataModel({required this.total, required this.limit, required this.skip, required this.quotes});

  factory QuoteDataModel.fromJson(Map<String, dynamic> json) {
    List<QuoteModel> mQuotes = [];

    for(Map<String, dynamic> eachQuote in json['quotes']) {
      mQuotes.add(QuoteModel.fromJson(eachQuote));
    }

    return QuoteDataModel(
      total: json['total'], 
      limit: json['limit'], 
      skip: json['skip'], 
      quotes: mQuotes);
  }
}