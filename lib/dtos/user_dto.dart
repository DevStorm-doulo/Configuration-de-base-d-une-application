class UserDto {
  final int id;
  final String fullName;
  final String email;
  final String entreprise;

  UserDto({
    required this.id,
    required this.fullName,
    required this.email,
    required this.entreprise,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as int,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      entreprise: json['entreprise'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'entreprise': entreprise,
    };
  }

}
