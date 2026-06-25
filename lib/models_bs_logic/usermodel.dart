class UserModel {
  UserModel({
    this.name, 
    this.photo
  });
  
  final String? name;
  final String? photo;

  Map<String, dynamic> toMap() => {
    'name': name,
    'photo': photo
  };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    name: map['name'],
    photo: map['photo']
  );

  UserModel copyWith({
    String? name,
    String? photo
  }) => UserModel(
    name: name ?? this.name,
    photo: photo ?? this.photo
  );
}