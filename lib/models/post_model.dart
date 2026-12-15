// class PostModel {
//   int? userId;
//   int? id;
//   String? title;
//   String? body;
//
//   PostModel({this.userId, this.id, this.title, this.body});
//
//   PostModel.fromJson(Map<String, dynamic> json) {
//     userId = json['userId'];
//     id = json['id'];
//     title = json['title'];
//     body = json['body'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['userId'] = userId;
//     data['id'] = id;
//     data['title'] = title;
//     data['body'] = body;
//     return data;
//   }
// }

class UserResponse {
  List<User>? results;

  UserResponse({this.results});

  UserResponse.fromJson(Map<String, dynamic> json) {
    results = (json['results'] as List)
        .map((user) => User.fromJson(user))
        .toList();
  }
}

class User {
  Name? name;
  Dob? dob;

  User({this.name, this.dob});

  User.fromJson(Map<String, dynamic> json) {
    name = Name.fromJson(json['name']);
    dob = Dob.fromJson(json['dob']);
  }
}

class Name {
  String? title;
  String? first;
  String? last;

  Name({this.title, this.first, this.last});

  Name.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    first = json['first'];
    last = json['last'];
  }
}

class Dob {
  int? age;

  Dob({this.age});

  Dob.fromJson(Map<String, dynamic> json) {
    age = json['age'];
  }
}
