class Expense {
  final String id;
  final double amount;
  final Category category;
  final String payee;
  final DateTime date;
  String? notes;
  
  
  List<Tag>? tags;

  Expense({ required this.id,
            required this.amount, 
            required this.category, 
            required this.date,
            required this.payee,
            this.notes,
            this.tags});

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(id: json["id"],
                   amount: json["amount"], 
                   category: Category.fromJson(json: json["category"]), 
                   date: DateTime.parse(json["date"]),
                   payee: json["payee"],
                   notes: json["notes"],
                   tags: json["tags"].map((tag) => Tag.fromJson(json: tag as Map<String, dynamic>)).toList(),
                   );
  }

  Map<String,dynamic> toJson() {
    return ({
      "amount": amount,
      "category": category.name,
      "datetime": date,
      "tags": tags?.map((item) => item.name).toList(),
    });
  }

}

class Category {
  final String id;
  final String name;

  Category({required this.id, required this.name});

  factory Category.fromJson({required Map<String,dynamic> json}){
    return Category(name:json["name"],
                    id: json["id"]);
  }

  Map<String,dynamic> toJson() {
    return({"name": name, "id": id});
  }
}


class Tag {
  final String id;
  final String name;

  Tag({required this.id, required this.name});

  factory Tag.fromJson({required Map<String,dynamic> json}){
    return Tag(id: json["id"], name:json["name"]);
  }

  Map<String,dynamic> toJson() {
    return({"id": id, "name": name});
  }
}